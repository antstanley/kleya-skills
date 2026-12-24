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
    shards = [s for s in (names[i :: args.shards] for i in range(args.shards)) if s]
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
               "--allow-tools", "Write", "Edit", "--ablation", "none", "--threshold", "0",
               "--model", args.model, "--judge-model", args.judge_model, "--runs", str(runs),
               "-j", str(JOBS), "--output-dir", str(out / f"output{runs}-{i}"), "--json", str(report)] + ["--keep-temp"] * args.keep_temp
        procs.append((report, subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE, text=True)))
    results = {}
    for report, proc in procs:
        err = proc.communicate()[1]
        if not report.exists():
            sys.exit(f"claude plugin eval failed:\n{err}")
        for case in json.loads(report.read_text())["cases"]:
            results[case["name"]] = case["arms"]["with"]
    missing = set(names) - set(results)
    if missing:
        sys.exit(f"cases that did not run: {', '.join(sorted(missing))}")
    return results


def blocked(r):
    """True if the run, or its judge, was refused by the account and not by the skill."""
    text = " ".join([r["error"] or ""] + [g["explanation"] for g in r["graders"]])
    return re.search(r"hit your .*limit|usage credits|rate.?limit|authenticat|/login", text, re.I)


def why(r):
    lines = [f"{g['name']}: {g['explanation']}" for g in r["graders"] if not g["passed"]]
    # The trigger cases stop at the turn limit on purpose, so don't report it for them.
    if r["error"] and ("maximum number of turns" not in r["error"] or not lines):
        lines.insert(0, r["error"])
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
        runs = results[n]
        good = sum(r["passed"] for r in runs)
        if good == len(runs):
            continue
        flaky = good * 2 > len(runs)
        failed += not flaky
        print(f"\n{'FLAKY' if flaky else 'FAIL '} {n} ({good}/{len(runs)})")
        for line in dict.fromkeys(l for r in runs if not r["passed"] for l in why(r)):
            print(f"      {line[:300]}")
    slow = sorted(names, key=lambda n: -results[n][0]["durationSeconds"])[:3]
    cost = sum(r["costUsd"] + r["judgeCostUsd"] for rs in results.values() for r in rs)
    print(f"\n{len(names) - failed}/{len(names)} passed in {time.time() - start:.0f}s, about ${cost:.2f} at list price")
    print("slowest: " + ", ".join(f"{n} {results[n][0]['durationSeconds']}s" for n in slow))
    sys.exit(bool(failed))


if __name__ == "__main__":
    main()
