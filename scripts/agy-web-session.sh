#!/usr/bin/env bash
set -euo pipefail

export HOME="/home/opc"
export TERM="xterm-256color"
export COLORTERM="truecolor"
export PATH="/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:$PATH"

cd /home/opc

exec tmux new-session -A -s agy /bin/bash -lc '
  cd /home/opc
  echo "Antigravity CLI (Oracle PC) — sessao persistente tmux (agy)"
  echo "Comandos uteis: /swarm, /swarm board, /model, /plan, /exit"
  echo ""
  agy || true
  exec /bin/bash -l
'
