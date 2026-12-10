#!/usr/bin/env bash
set -euo pipefail
umask 077
mkdir -p "$HOME/.vnc"
if [ ! -s "$HOME/.vnc/passwd" ] || [ ! -s "$HOME/.vnc/desktop-password" ]; then
  echo "Senha individual indisponível. O desktop não será iniciado." >&2
  exit 1
fi
# Pare apenas a sessão anterior deste usuário e o proxy iniciado por este script.
if [ -f "$HOME/.vnc/novnc.pid" ]; then
  pid=$(cat "$HOME/.vnc/novnc.pid")
  if [[ "$pid" =~ ^[0-9]+$ ]] && [ -r "/proc/$pid/cmdline" ] && tr "\0" " " < "/proc/$pid/cmdline" | grep -q '[w]ebsockify.*6080'; then
    kill "$pid" 2>/dev/null || true
  fi
  rm -f "$HOME/.vnc/novnc.pid"
fi
vncserver -kill :1 2>/dev/null || true
sleep 1
vncserver :1 -geometry 1920x1080 -depth 24 -localhost yes -SecurityTypes VncAuth -rfbauth "$HOME/.vnc/passwd" -xstartup "$HOME/.vnc/xstartup"
nohup websockify --web=/usr/share/novnc 6080 127.0.0.1:5901 > "$HOME/.vnc/novnc.log" 2>&1 &
pid=$!
echo "$pid" > "$HOME/.vnc/novnc.pid"
# O proxy pode demorar para responder após a inicialização do Codespace.
# Tente por até 30 vezes e encerre se o processo terminar antes disso.
ready=false
for attempt in $(seq 1 30); do
  if ! kill -0 "$pid" 2>/dev/null; then
    break
  fi
  if curl --fail --silent --max-time 1 http://127.0.0.1:6080/vnc.html >/dev/null; then
    ready=true
    break
  fi
  sleep 1
done
if [ "$ready" != true ]; then
  kill "$pid" 2>/dev/null || true
  rm -f "$HOME/.vnc/novnc.pid"
  vncserver -kill :1 2>/dev/null || true
  echo "O desktop não iniciou. Consulte ~/.vnc/novnc.log" >&2
  exit 1
fi
echo "Desktop pronto na porta 6080. Para ver a senha: bash ~/MeuPC/ver-senha.sh"
