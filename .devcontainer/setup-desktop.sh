#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends xfce4 xfce4-goodies tigervnc-standalone-server tigervnc-common novnc websockify epiphany-browser thunar mousepad
sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

mkdir -p "$HOME/.vnc" "$HOME/MeuPC"
# Senha do acesso remoto, troque depois no Codespace se quiser
printf "meupc123\nmeupc123\n" | vncpasswd -f > "$HOME/.vnc/passwd"
chmod 600 "$HOME/.vnc/passwd"

cat > "$HOME/.vnc/xstartup" <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startxfce4 &
EOF
chmod +x "$HOME/.vnc/xstartup"
