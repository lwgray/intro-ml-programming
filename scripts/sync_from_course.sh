#!/usr/bin/env bash
# Sync student-facing course content from the (private) course source repo
# into this (PUBLIC) launchable repo.
#
#   scripts/sync_from_course.sh <course-source-dir>            # dry run: show what would change
#   scripts/sync_from_course.sh <course-source-dir> --apply    # copy, then scan
#
# What it copies, for each week 1-11:
#   <src>/weekN/student_materials/  ->  weekN/student_materials/
#   <src>/weekN/appendices/         ->  weekN/appendices/
# Nothing else: never teaching_guide/, instructor_materials/, answer keys,
# week READMEs (this repo's READMEs are hand-edited student versions), or
# anything matched by scripts/sync_excludes.txt.
#
# It never deletes. Files removed or renamed in the course source are listed
# under "only in the launchable repo" so you can decide (git rm) by hand.
#
# After --apply it scans every changed/new file for private details (local
# paths, emails, claude.ai artifact links). Fix any hit before committing:
# this repo is public.
set -euo pipefail

SRC="${1:?usage: scripts/sync_from_course.sh <course-source-dir> [--apply]}"
MODE="${2:-}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
EXCL="$HERE/scripts/sync_excludes.txt"
cd "$HERE"

[ -d "$SRC/week1/student_materials" ] || { echo "not a course source dir: $SRC" >&2; exit 1; }

RSYNC_FLAGS=(-a --checksum --itemize-changes --exclude-from="$EXCL")
[ "$MODE" = "--apply" ] || RSYNC_FLAGS+=(--dry-run)

echo "== ${MODE:---dry-run} : $SRC -> $HERE"
for w in $(seq 1 11); do
  for part in student_materials appendices; do
    [ -d "$SRC/week$w/$part" ] || continue
    changes=$(rsync "${RSYNC_FLAGS[@]}" "$SRC/week$w/$part/" "week$w/$part/" | grep '^>f' || true)
    [ -n "$changes" ] && { echo "-- week$w/$part"; echo "$changes" | sed 's/^>f[^ ]* /   /'; }
  done
done

echo
echo "== only in the launchable repo (removed/renamed upstream? decide by hand):"
for w in $(seq 1 11); do
  for part in student_materials appendices; do
    [ -d "$SRC/week$w/$part" ] && [ -d "week$w/$part" ] || continue
    diff -rq -x .DS_Store -x .gitignore -x '*.keras' -x '*.pkl' -x 'flowers' \
      "$SRC/week$w/$part" "week$w/$part" 2>/dev/null \
      | grep "^Only in week$w/$part" | sed 's/^/   /' || true
  done
done

if [ "$MODE" = "--apply" ]; then
  echo
  echo "== privacy scan of changed and new files"
  hits=$(git ls-files -m -o --exclude-standard -z \
    | xargs -0 grep -l -I -E '/Users/|/home/[a-z]+/|@gmail\.com|claude\.ai/(code/)?artifact|org=[0-9a-f-]{20}' 2>/dev/null || true)
  if [ -n "$hits" ]; then
    echo "!! FIX BEFORE COMMITTING (private details found):"; echo "$hits" | sed 's/^/   /'; exit 2
  fi
  echo "   clean"
  echo
  echo "Next: review 'git status' / 'git diff', update any week README by hand,"
  echo "then commit and push. Content-only pushes need no image rebuild."
fi
