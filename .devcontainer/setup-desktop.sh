#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends xfce4 xfce4-goodies tigervnc-standalone-server tigervnc-common novnc websockify epiphany-browser thunar mousepad
sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

mkdir -p "$HOME/.vnc" "$HOME/MeuPC" "$HOME/Pictures" "$HOME/Desktop"

# Senha do acesso remoto - TROQUE depois dentro do Codespace com ~/MeuPC/trocar-senha.sh
printf "1JUsVFtA\n1JUsVFtA\n" | vncpasswd -f > "$HOME/.vnc/passwd"
chmod 600 "$HOME/.vnc/passwd"

# Papel de parede azul estilo Windows 11, gerado localmente
convert -size 1920x1080 gradient:#0B5ED7-#00A4EF "$HOME/Pictures/windows11.jpg" 2>/dev/null || true

cat > "$HOME/.vnc/xstartup" <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startxfce4 &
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

# Trocar a senha dentro do Codespace, sem deixar a senha nova no GitHub
cat > "$HOME/MeuPC/trocar-senha.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
echo "Digite a nova senha do desktop (maximo 8 caracteres) e confirme."
vncpasswd
vncserver -kill :1 2>/dev/null || true
sleep 1
vncserver :1 -geometry 1920x1080 -depth 24 -localhost no
echo "Senha trocada. Recarregue a pagina do desktop no navegador."
EOF
chmod +x "$HOME/MeuPC/trocar-senha.sh"
