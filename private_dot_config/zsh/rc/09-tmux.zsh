# tmux auto-start DISABLED.
# Previously: `exec tmux new-session` on every interactive shell startup.
#   -> Caused the visible blink on terminal open (tmux init + plugin paint).
#   -> Also polluted `tmux ls` with one session per terminal window.
#
# opencode team mode spawns its own tmux sessions on demand, so we do NOT
# need to be inside tmux at shell startup. Keep this file empty on purpose.
#
# To re-enable manually, uncomment:
# if [[ -z $TMUX && -o interactive ]]; then
#   command -v tmux >/dev/null 2>&1 && exec tmux new-session
# fi
