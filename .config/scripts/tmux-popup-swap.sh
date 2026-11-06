#!/bin/bash

popup_session="$1"
target="$2"
src="${popup_session#_popup_}"
src="${src#_claude_}"
client="$(tmux list-clients -t "=$src" -F '#{client_name}' | head -1)"

tmux detach-client -s "=$popup_session"
sleep 0.1

case "$target" in
term) tmux display-popup -c "$client" -w 80% -h 85% -b heavy -S fg=#6e94b2 -E ~/.config/scripts/tmux-show-popup.sh "$src" ;;
claude) tmux display-popup -c "$client" -w 80% -h 85% -b heavy -S fg=#d97757 -E ~/.config/scripts/tmux-claude-popup.sh "$src" ;;
esac
