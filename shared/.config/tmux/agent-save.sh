#!/usr/bin/env bash
# tmux-resurrect post-save-all hook: saves what resurrect does not, the @popup tag of each
# popup session and the pi session of each agent pane, for agent-restore.sh.
dir=$(tmux show -gqv @resurrect-dir)
dir=${dir:-${XDG_DATA_HOME:-$HOME/.local/share}/tmux/resurrect}
dir=${dir/#\~/$HOME}
tmux list-sessions -F 'session	#{session_name}	#{@popup}' | awk -F'\t' '$3 != ""' >"$dir/agents.txt"
tmux list-panes -a -F 'pane	#{session_name}:#{window_index}.#{pane_index}	#{@pi_session}' | awk -F'\t' '$3 != ""' >>"$dir/agents.txt"
