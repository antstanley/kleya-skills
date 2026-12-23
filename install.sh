#!/bin/sh
# Copy every skill in this checkout into a generic .agents/skills directory.
#
#   ./install.sh                  install to ~/.agents/skills
#   ./install.sh --project [DIR]  install to DIR/.agents/skills (default: .)
#   ./install.sh --force          also replace same-named skills we didn't install
set -eu

MARKER=.installed-by-kleya-skills
root=$(cd "$(dirname "$0")" && pwd)
dest=$HOME/.agents/skills
force=0

while [ $# -gt 0 ]; do
  case $1 in
    --project)
      shift
      base=.
      case ${1:-} in
        ''|-*) ;;
        *) base=$1; shift ;;
      esac
      [ -d "$base" ] || { echo "install.sh: no such directory: $base" >&2; exit 1; }
      dest=$(cd "$base" && pwd)/.agents/skills
      ;;
    --force) force=1; shift ;;
    -h|--help) sed -n '2,6s/^# \{0,1\}//p' "$0"; exit 0 ;;
    *) echo "install.sh: unknown option: $1 (try --help)" >&2; exit 1 ;;
  esac
done

found=0
skipped=0
for skill in "$root"/skills/*/; do
  skill=${skill%/}
  [ -f "$skill/SKILL.md" ] || continue
  found=1
  name=$(basename "$skill")
  target=$dest/$name

  if { [ -e "$target" ] || [ -L "$target" ]; } && [ ! -f "$target/$MARKER" ] && [ $force -eq 0 ]; then
    echo "skipped $name: $target already exists (use --force to replace it)" >&2
    skipped=1
    continue
  fi

  # Copy beside the target first, so a failed copy leaves the old version alone.
  mkdir -p "$dest"
  stage=$(mktemp -d "$dest/.kleya-skills.XXXXXX")
  trap 'rm -rf "$stage"' EXIT
  cp -R "$skill" "$stage/$name"
  touch "$stage/$name/$MARKER"
  rm -rf "$target"
  mv "$stage/$name" "$target"
  rmdir "$stage"
  echo "installed $name -> $target"
done

[ $found -eq 1 ] || { echo "install.sh: no skills found in $root/skills" >&2; exit 1; }
exit $skipped
