#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/.vnc"
# Para um desktop anterior, se houver
vncserver -kill :1 2>/dev/null || true
sleep 1
# Desktop 1920x1080, na porta VNC 5901
vncserver :1 -geometry 1920x1080 -depth 24 -localhost no
# noVNC na porta 6080, abra no navegador
nohup websockify --web=/usr/share/novnc 6080 localhost:5901 > "$HOME/.vnc/novnc.log" 2>&1 &
echo "Desktop pronto em http://localhost:6080/vnc.html"
