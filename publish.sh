#!/usr/bin/env bash
# publish.sh — commit and push new/updated journal entries.
#
# Lives in the root of the cybersecurity-learning-journal repo. Any system
# (DysruptIt Mentorship Log, personal log, …) writes its entries into:
#     journal/YYYY/MM/YYYY-MM-DD-<source>-<topic>.md
#     indexes/<source>.md
# This script rebuilds README.md from README.header.md + indexes/*.md,
# scans for secrets, then commits as "Journal: 3 new entries" and pushes.
#
# Usage:  ./publish.sh            commit + push
#         ./publish.sh --dry-run  show what would be committed, change nothing
#         ./publish.sh --force    skip the secret scan (only after checking!)

set -euo pipefail
cd "$(dirname "$0")"

DRY=0; FORCE=0
for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY=1 ;;
    --force)      FORCE=1 ;;
    -h|--help)    sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $arg (try --help)" >&2; exit 2 ;;
  esac
done

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "✗ $(pwd) is not a git repository. Run setup-journal-repo.sh first." >&2
  exit 1
fi
mkdir -p journal indexes

# ---------- 1. Rebuild README.md ----------
entries=$(find journal -type f -name '*.md' | wc -l | tr -d ' ')
minutes=$(grep -rh '^duration_minutes:' journal 2>/dev/null | awk '{s+=$2} END {print s+0}')
hours=$(awk -v m="$minutes" 'BEGIN { printf "%.1f", m/60 }')
sources=$(find indexes -maxdepth 1 -type f -name '*.md' | wc -l | tr -d ' ')
{
  if [ -f README.header.md ]; then cat README.header.md; else echo "# Cybersecurity Learning Journal"; fi
  echo
  echo "**${entries} entries · ${hours} hours logged · ${sources} source(s)** — updated $(date '+%b %-d, %Y')"
  echo
  for f in indexes/*.md; do
    [ -f "$f" ] || continue
    cat "$f"; echo
  done
} > README.md

# ---------- 2. Stage journal files only ----------
paths=""
for p in journal indexes README.md README.header.md publish.sh .gitignore; do
  [ -e "$p" ] && paths="$paths $p"
done
# shellcheck disable=SC2086
git add -A -- $paths

if git diff --cached --quiet; then
  echo "✓ Nothing new to publish."
  exit 0
fi

# ---------- 3. Secret scan on what's about to be committed ----------
PATTERN='(flag|htb|thm|picoctf|ctf)\{[^}[:space:]]*\}|-----BEGIN [A-Z ]*PRIVATE KEY-----|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{30,}|eyJ[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\.|(password|passwd|pwd|secret|token|api[ _-]?key)[[:space:]]*[:=][[:space:]]*[^[:space:]]+|([0-9]{1,3}\.){3}[0-9]{1,3}'
hits=$(git diff --cached -U0 -- journal indexes | grep '^+' | grep -v '^+++' | grep -inE "$PATTERN" | grep -vE '127\.0\.0\.1|0\.0\.0\.0' || true)
if [ -n "$hits" ] && [ "$FORCE" -eq 0 ]; then
  echo "✗ Possible secrets found in the changes — nothing was committed:" >&2
  echo "$hits" | sed 's/^/    /' | head -20 >&2
  echo >&2
  echo "  Remove them (or mark the entry private in the app), then run ./publish.sh again." >&2
  echo "  If you've checked and they're safe (e.g. example values), run: ./publish.sh --force" >&2
  git reset -q
  exit 1
fi

# ---------- 4. Commit message ----------
count() { git diff --cached --name-only --diff-filter="$1" -- journal | grep -c '\.md$' || true; }
new=$(count A); upd=$(count M); del=$(count D)
plural() { if [ "$1" -eq 1 ]; then echo "$2"; else echo "$3"; fi; }
parts=""
[ "$new" -gt 0 ] && parts="$new new $(plural "$new" entry entries)"
[ "$upd" -gt 0 ] && parts="${parts:+$parts, }$upd updated"
[ "$del" -gt 0 ] && parts="${parts:+$parts, }$del removed"
[ -z "$parts" ] && parts="update index"
msg="Journal: $parts"

if [ "$DRY" -eq 1 ]; then
  echo "Would commit: \"$msg\""
  git diff --cached --name-status | sed 's/^/    /'
  git reset -q
  exit 0
fi

git commit -q -m "$msg"
echo "✓ Committed: $msg"

# ---------- 5. Push ----------
branch=$(git rev-parse --abbrev-ref HEAD)
if ! git remote get-url origin >/dev/null 2>&1; then
  echo "! No 'origin' remote yet — commit kept locally."
  echo "  Add one with: git remote add origin https://github.com/<you>/cybersecurity-learning-journal.git"
  exit 0
fi
if git rev-parse --abbrev-ref --symbolic-full-name '@{u}' >/dev/null 2>&1; then
  push_cmd=(git push)
else
  push_cmd=(git push -u origin "$branch")
fi
if "${push_cmd[@]}"; then
  echo "✓ Pushed to $(git remote get-url origin)"
else
  echo "! Push failed — your commit is saved locally." >&2
  echo "  If the GitHub repo doesn't exist yet, create it (empty, no README), then run:" >&2
  echo "      git push -u origin $branch" >&2
  exit 1
fi
