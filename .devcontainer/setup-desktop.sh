#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends xfce4 xfce4-goodies tigervnc-standalone-server tigervnc-common tigervnc-tools novnc websockify dbus-x11 openssl curl epiphany-browser thunar mousepad
sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

mkdir -p "$HOME/.vnc" "$HOME/MeuPC" "$HOME/Pictures" "$HOME/Desktop"

# Senha diferente para cada contêiner; nunca fica no repositório ou nos logs.
umask 077
if [ ! -e "$HOME/.vnc/passwd" ] && [ ! -e "$HOME/.vnc/desktop-password" ]; then
  openssl rand -base64 6 > "$HOME/.vnc/desktop-password"
  if ! vncpasswd -f < "$HOME/.vnc/desktop-password" > "$HOME/.vnc/passwd"; then
    rm -f "$HOME/.vnc/passwd" "$HOME/.vnc/desktop-password"
    exit 1
  fi
elif [ ! -s "$HOME/.vnc/passwd" ] || [ ! -s "$HOME/.vnc/desktop-password" ]; then
  echo "Erro: arquivos de senha incompletos. O desktop não será iniciado." >&2
  exit 1
fi
chmod 600 "$HOME/.vnc/passwd" "$HOME/.vnc/desktop-password"
cat > "$HOME/MeuPC/ver-senha.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
cat "$HOME/.vnc/desktop-password"
EOF
chmod 700 "$HOME/MeuPC/ver-senha.sh"

# Papel de parede azul estilo Windows 11, gerado localmente
convert -size 1920x1080 gradient:#0B5ED7-#00A4EF "$HOME/Pictures/windows11.jpg" 2>/dev/null || true

cat > "$HOME/.vnc/xstartup" <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec dbus-run-session -- startxfce4
EOF
chmod +x "$HOME/.vnc/xstartup"

# Atalhos na Area de trabalho: Navegador e Arquivos
cat > "$HOME/Desktop/Navegador.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Navegador
Exec=epiphany-browser
Icon=web-browser
Terminal=false
EOF
cat > "$HOME/Desktop/Arquivos.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Arquivos
Exec=thunar
Icon=file-manager
Terminal=false
EOF
chmod +x "$HOME/Desktop/Navegador.desktop" "$HOME/Desktop/Arquivos.desktop"

# A senha é gerada na criação e não é publicada no GitHub.
