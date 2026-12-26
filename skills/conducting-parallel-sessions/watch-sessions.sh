#!/usr/bin/env bash
# Watch tmux agent sessions for a conductor. One line per event; run it under Monitor.
# Usage: watch-sessions.sh [-r owner/repo]... [-m minutes] session...
# Events: a session goes idle (finished or asking) or disappears, main moves in a repo, time is up.
set -u
repos=(); minutes=28
while getopts "r:m:" o; do case $o in r) repos+=("$OPTARG");; m) minutes=$OPTARG;; *) exit 2;; esac; done
shift $((OPTIND - 1))
[ $# -gt 0 ] || { echo "usage: $0 [-r owner/repo]... [-m minutes] session..." >&2; exit 2; }
d=$(mktemp -d); trap 'rm -rf "$d"' EXIT
# What Claude Code shows while working, or while waiting on its own agents or shells.
busy='esc to interrupt|Waiting for [0-9]+ background|[0-9]+ (shell|monitor)s? still running|^ *◯ '
end=$(( $(date +%s) + minutes * 60 )); n=0
while [ "$(date +%s)" -lt "$end" ]; do
  for s in "$@"; do
    if ! tmux has-session -t "=$s" 2>/dev/null; then st=gone
    else
      st=idle   # idle only if three looks in a row show no sign of work
      for _ in 1 2 3; do
        tmux capture-pane -p -t "$s" 2>/dev/null | grep -qE "$busy" && { st=busy; break; }
        sleep 2
      done
    fi
    old=$(cat "$d/$s" 2>/dev/null || true)
    [ "$st" != "$old" ] && [ "$st" != busy ] && echo "$s: $st"
    echo "$st" > "$d/$s"
  done
  if [ $((n % 4)) -eq 0 ]; then
    for r in ${repos[@]+"${repos[@]}"}; do
      f="$d/main-${r//\//_}"
      h=$(gh api "repos/$r/commits/main" --jq '.sha[:8]+" "+(.commit.message|split("\n")[0])' 2>/dev/null) || continue
      [ -f "$f" ] && [ "$h" != "$(cat "$f")" ] && echo "main moved in $r: $h"
      echo "$h" > "$f"
    done
  fi
  n=$((n + 1)); sleep 15
done
echo "TICK: refresh the board and start this watcher again"
