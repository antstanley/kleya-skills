#!/usr/bin/env python3
"""Run the skill evals with `claude plugin eval` and summarise them.

  scripts/evals.py                  quick set: the `triggers` and `smoke` cases
  scripts/evals.py all              every case
  scripts/evals.py spec-reviewer    cases with these tags (skill names, triggers, smoke)
  scripts/evals.py --case 'trigger-none-*'

Each case runs once. A case that fails runs twice more and passes only if two of
the three runs pass; it is then reported as flaky. Exits 1 if any case fails, or
2 if a usage limit or sign-in problem stopped cases from running.
"""
import argparse, json, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
JOBS = 8  # The most that `claude plugin eval` allows in one process.


def cases():
    found = {}
    for f in sorted((ROOT / "evals").glob("**/case.yaml")):
        if "results" in f.parts:
            continue
        text = f.read_text()
        name = re.search(r"^name: *(\S+)", text, re.M)[1]
        if name in found:
            sys.exit(f"duplicate case name: {name}")
        found[name] = f.parent, re.findall(r"[\w-]+", re.search(r"^tags: *\[(.*)\]", text, re.M)[1])
    return found


def run(names, known, args, runs, out):
    """Split the cases over `shards` processes and return {name: [run, ...]}.

    Each process gets its own copy of the skills and its cases: `--case` takes a
    single glob, and a copy keeps edits made during a run out of the results.
    """
    # Cases that list Bash get `git`, in a process of their own: a grant covers every case
    # in its process, and the others would try shell commands instead of the file tools.
    git = [n for n in names if re.search(r"allowed_tools:.*\bBash\b", (known[n][0] / "case.yaml").read_text())]
    rest = [n for n in names if n not in git]
    shards = [s for s in [*(rest[i :: args.shards] for i in range(args.shards)), git] if s]
    procs = []
    for i, shard in enumerate(shards):
        copy = out / f"plugin{runs}-{i}"
        for part in (".claude-plugin", "skills"):
            shutil.copytree(Path(args.plugin) / part, copy / part)
        dirs = [known[n][0] for n in shard]
        for d in dirs + [f for f in (ROOT / "evals").glob("**/_fixtures")]:
            shutil.copytree(d, copy / d.relative_to(ROOT), dirs_exist_ok=True)
        report = out / f"report{runs}-{i}.json"
        cmd = ["claude", "plugin", "eval", str(copy), "--trust-plugin", "--scaffold", "--no-publish",
               "--allow-tools", "Write", "Edit", *(["Bash(git *)"] if shard is git else []), "--ablation", "none", "--threshold", "0",
               "--model", args.model, "--judge-model", args.judge_model, "--runs", str(runs),
               "-j", str(JOBS), "--output-dir", str(out / f"output{runs}-{i}"), "--json", str(report), "--keep-temp"]
        procs.append((report, subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE, text=True)))
    results = {}
    for report, proc in procs:
        err = proc.communicate()[1]
        if not report.exists():
            sys.exit(f"claude plugin eval failed:\n{err}")
        for case in json.loads(report.read_text())["cases"]:
            results[case["name"]] = case["arms"]["with"]
            for n, r in enumerate(case["arms"]["with"], 1):
                collect(r, out / "traces" / f"{case['name']}-{runs}-{n}.jsonl", args.keep_temp)
    missing = set(names) - set(results)
    if missing:
        sys.exit(f"cases that did not run: {', '.join(sorted(missing))}")
    return results


def collect(r, saved, keep):
    """Save a failed run's trace, note any skill file it was refused, and remove its temp folder."""
    trace = Path(r["tracePath"] or "")
    if not trace.is_file():
        return
    text = trace.read_text(encoding="utf-8", errors="replace")
    r["refused"] = refused(text)
    if not r["passed"]:
        saved.parent.mkdir(exist_ok=True)
        saved.write_text(text, encoding="utf-8")
    folder = trace.parent.parent  # <temp>/e-XXXXXX/out/trace.jsonl
    if not keep and re.fullmatch(r"e-\w{6}", folder.name):
        remove(folder)


def remove(folder):
    """Delete a run's temp folder. It holds links into the real home folder, so never follow one."""
    for locked in (folder, folder / "sealed"):  # claude plugin eval takes away our access to these
        if locked.is_dir() and not locked.is_symlink():
            locked.chmod(0o700)
    if not shutil.rmtree.avoids_symlink_attacks:
        return
    try:
        shutil.rmtree(folder)
    except OSError as e:
        print(f"could not remove {folder}: {e}")


def refused(trace):
    """Return a skill file that the sandbox would not let the run read, if any."""
    reads = {}
    for line in trace.splitlines():
        message = json.loads(line).get("message") if line.startswith("{") else None
        content = message.get("content") if isinstance(message, dict) else None
        for part in content if isinstance(content, list) else []:
            if part.get("type") == "tool_use" and part["name"] == "Read":
                reads[part["id"]] = part["input"].get("file_path", "")
            path = reads.get(part.get("tool_use_id"), "")
            if part.get("is_error") and "/skills/" in path and "denied" in str(part.get("content")):
                return path
    return None


def blocked(r):
    """True if the run, or its judge, was refused by the account and not by the skill."""
    text = " ".join([r["error"] or ""] + [g["explanation"] for g in r["graders"]])
    return re.search(r"hit your .*limit|usage credits|rate.?limit|authenticat|/login", text, re.I)


def why(r):
    lines = [f"{g['name']}: {g['explanation']}" for g in r["graders"] if not g["passed"]]
    # The trigger cases stop at the turn limit on purpose, so don't report it for them.
    if r["error"] and ("maximum number of turns" not in r["error"] or not lines):
        lines.insert(0, r["error"])
    if r.get("refused"):
        lines.insert(0, f"not the skill's fault: the sandbox refused to read {r['refused']}")
    return lines or ["no graders ran"]


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("tags", nargs="*")
    p.add_argument("--case", help="glob over case names, instead of tags")
    p.add_argument("--model", default="sonnet")
    p.add_argument("--judge-model", default="haiku")
    p.add_argument("--shards", type=int, default=3, help=f"processes, each running {JOBS} cases at once")
    p.add_argument("--plugin", default=str(ROOT), help="test the skills in another copy of this repo")
    p.add_argument("--runs", type=int, default=1, help="runs per case before any retry")
    p.add_argument("--no-retry", action="store_true", help="don't rerun failures")
    p.add_argument("--keep-temp", action="store_true", help="keep each run's files; report*.json has the paths")
    args = p.parse_args()
    if args.case and args.tags:
        p.error(f"use tags or --case, not both: {args.tags}")
    args.tags = args.tags or ["triggers", "smoke"]

    known = cases()
    if args.case:
        from fnmatch import fnmatch
        names = [n for n in known if fnmatch(n, args.case)]
    else:
        names = [n for n, (_, tags) in known.items() if "all" in args.tags or set(tags) & set(args.tags)]
    if not names:
        sys.exit("no cases match")

    start = time.time()
    out = Path(tempfile.mkdtemp(prefix="kleya-evals-"))
    print(f"{len(names)} cases on {args.model}; output in {out}")
    results = run(names, known, args, args.runs, out)
    bad = [n for n in names if not results[n][0]["passed"]]
    stopped = [n for n in names if any(blocked(r) for r in results[n])]
    if stopped:
        r = next(r for r in results[stopped[0]] if blocked(r))
        print(f"\nSTOPPED: {len(stopped)} of {len(names)} cases did not run. {r['error'] or ''}")
        for n in bad:
            if n not in stopped:
                print(f"failed once, not retried: {n}: {'; '.join(why(results[n][0]))[:300]}")
        sys.exit(2)
    if bad and args.runs == 1 and not args.no_retry:
        for n, runs in run(bad, known, args, 2, out).items():
            results[n] += [r for r in runs if not blocked(r)]
            if len(results[n]) < 3:
                print(f"\nSTOPPED: a usage limit or sign-in problem cut short the reruns of {n}")
                sys.exit(2)

    failed = 0
    for n in names:
        # A run that could not read the skill says nothing about it, so leave it out.
        runs = [r for r in results[n] if r["passed"] or not r.get("refused")] or results[n]
        if len(runs) < len(results[n]):
            print(f"\nIGNORED {len(results[n]) - len(runs)} run(s) of {n}: the sandbox refused to read a skill file")
        good = sum(r["passed"] for r in runs)
        if good == len(runs):
            continue
        flaky = good * 2 > len(runs)
        failed += not flaky
        print(f"\n{'FLAKY' if flaky else 'FAIL '} {n} ({good}/{len(runs)})")
        for line in dict.fromkeys(l for r in runs if not r["passed"] for l in why(r)):
            print(f"      {line[:300]}")
    if (out / "traces").exists():
        print(f"\ntraces of failed runs: {out / 'traces'}")
    slow = sorted(names, key=lambda n: -results[n][0]["durationSeconds"])[:3]
    cost = sum(r["costUsd"] + r["judgeCostUsd"] for rs in results.values() for r in rs)
    print(f"\n{len(names) - failed}/{len(names)} passed in {time.time() - start:.0f}s, about ${cost:.2f} at list price")
    print("slowest: " + ", ".join(f"{n} {results[n][0]['durationSeconds']}s" for n in slow))
    sys.exit(bool(failed))


if __name__ == "__main__":
    main()
