#!/usr/bin/env bash
set -euo pipefail

# Instala o agy-connector nativo para uso com o app Android/iOS AGY Remote,
# abre a porta UDP padrao no firewalld e registra o workspace principal.
curl -fsSL https://n4t.su/agy/ | sh -s -- --service

export PATH="$HOME/.local/bin:$PATH"

if command -v firewall-cmd >/dev/null 2>&1 && systemctl is-active --quiet firewalld; then
  sudo firewall-cmd --zone=public --add-port=58407/udp --permanent || true
  sudo firewall-cmd --reload || true
fi

agy-connector add-workspace /home/opc/numia-gemini || true
agy-connector check || true
agy-connector devices || true
