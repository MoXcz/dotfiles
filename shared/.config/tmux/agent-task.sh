#!/usr/bin/env bash
# usage: agent-task.sh <agent>
# Names the window after the task, so prefix S and the status bar say what each agent does.
read -rp "task: " task
tmux rename-window -t "$TMUX_PANE" "${task:-agent}"
exec $1
