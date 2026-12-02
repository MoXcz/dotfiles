#!/usr/bin/env bash
# tmux-resurrect post-restore-all hook: tags popup sessions again and resumes pi in each agent pane.
dir=$(tmux show -gqv @resurrect-dir)
dir=${dir:-${XDG_DATA_HOME:-$HOME/.local/share}/tmux/resurrect}
dir=${dir/#\~/$HOME}
[ -f "$dir/agents.txt" ] || exit 0
while IFS=$'\t' read -r kind target value; do
  case $kind in
  session)
    tmux has-session -t "=$target" 2>/dev/null || continue
    tmux set -t "=$target:" @popup "$value"
    [ "$value" = agent ] && tmux set -t "=$target:" detach-on-destroy on
    ;;
  pane)
    [ -f "$value" ] || continue
    tmux send-keys -t "$target" "pi --session $(printf '%q' "$value")" Enter
    ;;
  esac
done <"$dir/agents.txt"
