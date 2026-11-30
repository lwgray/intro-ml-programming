#!/usr/bin/env bash
# Run the course notebooks end-to-end INSIDE a running Brev instance.
#
#   scripts/nbtest/launch_tests.sh <instance-name> <image-group>   # start (returns immediately)
#   scripts/nbtest/launch_tests.sh <instance-name> --status        # progress / results
#
# <image-group> is one of: part1 part2 vision transformers genai
# (the first column of notebooks.txt). Requires the Brev CLI, logged in:
# https://docs.nvidia.com/brev/cli/getting-started
#
# Notebooks are executed in the instance's course container with nbclient;
# executed copies go to /tmp/nbtest/ in the container, so the student copies
# are never overwritten. One summary line per notebook lands in
# /tmp/nbtest/results.jsonl; errors that come only from ____ student blanks
# are counted separately ("blank=").
set -euo pipefail
INST="${1:?usage: launch_tests.sh <instance> <image-group>|--status}"
GROUP="${2:?usage: launch_tests.sh <instance> <image-group>|--status}"
HERE="$(cd "$(dirname "$0")" && pwd)"
BREV="${BREV:-brev}"
command -v "$BREV" >/dev/null || BREV="$HOME/.local/bin/brev"
cd /tmp   # brev exec @script reads local paths; run from a neutral dir

if [ "$GROUP" = "--status" ]; then
  "$BREV" exec "$INST" 'C=$(docker ps --format "{{.Names}}" | grep jupyter | head -1); docker exec $C bash -c "grep -E \"^.(passed|errors|crashed|runner_error)\\]|ALL DONE\" /tmp/nbtest/run.log"' \
    2>&1 | tr '\r' '\n' | grep -E '^\[|ALL DONE' || echo "(no results yet)"
  exit 0
fi

NBS=$(awk -v g="$GROUP" '$1==g {print $2}' "$HERE/notebooks.txt" | tr '\n' ' ')
[ -n "$NBS" ] || { echo "no notebooks for group '$GROUP'" >&2; exit 1; }

REMOTE=$(mktemp /tmp/nbtest_remote.XXXXXX)
cat > "$REMOTE" <<EOF
#!/bin/bash
set -e
C=\$(docker ps --format '{{.Names}}' | grep jupyter | head -1)
[ -n "\$C" ] || { echo "course container not running yet"; exit 1; }
echo "container \$C"
docker exec \$C bash -c 'cd /intro-ml-programming && git log --oneline -1'
docker exec \$C bash -c 'rm -rf /tmp/nbtest && mkdir -p /tmp/nbtest && chmod 777 /tmp/nbtest'
docker exec -i \$C bash -c 'cat > /tmp/nbtest/run_nbs.py' <<'PYEOF'
$(cat "$HERE/run_nbs.py")
PYEOF
docker exec \$C chmod -R 777 /tmp/nbtest
# Run as the unprivileged user (uid 1000) so the test matches a student's session.
docker exec -d -u 1000 -e HOME=/tmp/nbtest \$C bash -c 'cd /tmp/nbtest && python run_nbs.py $NBS > /tmp/nbtest/run.log 2>&1'
sleep 5; docker exec \$C test -s /tmp/nbtest/run.log && echo "started: $(echo $NBS | wc -w | tr -d ' ') notebooks"
EOF
"$BREV" refresh >/dev/null 2>&1 || true
"$BREV" exec "$INST" "@$REMOTE" 2>&1 | tr '\r' '\n' | grep -v 'waiting for SSH' | grep -v '^\s*$' | tail -4
rm -f "$REMOTE"
echo "Check progress with: scripts/nbtest/launch_tests.sh $INST --status"
