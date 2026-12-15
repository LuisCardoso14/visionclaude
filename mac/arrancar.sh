#!/bin/bash
# Arranca (ou reaproveita) a sessão Claude com o canal VisionClaude, dentro de tmux.
export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin"
tmux has-session -t visionclaude 2>/dev/null && exit 0
cd "$HOME/Code/GitHub/visionclaude" || exit 1
tmux new-session -d -s visionclaude \
  "claude --dangerously-load-development-channels server:visionclaude"
