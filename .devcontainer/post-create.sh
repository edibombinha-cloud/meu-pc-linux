devcontainer/post-create.sh
#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  ca-certificates curl wget git unzip zip ffmpeg imagemagick \
  build-essential python3-venv python3-pip jq

sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

mkdir -p "$HOME/MeuPC"/{Documentos,Downloads,Projetos,Anotacoes,Exportados}
