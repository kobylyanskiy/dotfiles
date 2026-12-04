#!/bin/bash

src="${1:-$(tmux display -p '#S')}"
session="_claude_${src}"

if ! tmux has -t "$session" 2>/dev/null; then
	dir="$(tmux display -p -t "$src" '#{session_path}')"
	id="$(tmux new-session -dP -s "$session" -c "$dir" -F '#{session_id}' claude agents --cwd "$dir")"
	tmux set-option -t "$id" key-table claudepop
	tmux set-option -t "$id" status on
	tmux set-option -t "$id" status-position top
	tmux set-option -t "$id" status-style bg=default
	tmux set-option -t "$id" status-left-length 200
	tmux set-option -t "$id" status-left '#{@claude_info}'
	tmux set-option -t "$id" status-right '#[fg=#d97757,bold]M-w to close '
	tmux set-option -t "$id" window-status-format ''
	tmux set-option -t "$id" window-status-current-format ''
	tmux set-option -t "$id" prefix None
	session="$id"
fi

exec tmux attach -t "$session" >/dev/null
