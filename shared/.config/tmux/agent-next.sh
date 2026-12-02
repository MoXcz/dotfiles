#!/usr/bin/env bash
# usage: agent-next.sh <client>
# Switches the client to the agent that has waited longest: blocked first, then failed, then finished.
client="$1"
current=$(tmux display -p -c "$client" '#{pane_id}')
target=$(tmux list-panes -a -F '#{@popup} #{@agent_state} #{@agent_since} #{pane_id}' |
  awk -v current="$current" '
    $1 != "agent" || $4 == current { next }
    $2 == "blocked" { print 1, $3, $4 }
    $2 == "error"   { print 2, $3, $4 }
    $2 == "done"    { print 3, $3, $4 }' |
  sort -k1,1n -k2,2n | awk 'NR == 1 { print $3 }')
if [ -z "$target" ]; then
  tmux display-message -c "$client" "no agent is waiting"
  exit 0
fi
tmux switch-client -c "$client" -t "$target"
