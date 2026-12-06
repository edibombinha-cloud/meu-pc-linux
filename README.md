# Meu PC Linux - Ubuntu no navegador, estilo Windows 11

PC virtual no GitHub Codespaces (Ubuntu 24.04), com desktop no navegador
em estilo Windows 11: barra inferior, navegador, arquivos e terminal.

## Como abrir

1. Apague qualquer Codespace antigo deste repositorio.
2. No GitHub, em Code > Codespaces > Create codespace on main.
3. Escolha a maquina de **32 cores / 128 GB** (a maior do gratuito).
4. A primeira criacao leva alguns minutos. A porta **6080** abre sozinha
   no navegador, com o desktop.
5. Quando pedir a senha do VNC, use a senha gerada e enviada no chat.
   Ela tambem esta no arquivo `.devcontainer/setup-desktop.sh`.

## Potencia e cota gratis

- Configurado para 32 cores, 128 GB de memoria e 128 GB de armazenamento.
- O plano gratis tem 120 core-horas por mes. Com 32 cores, isso dura
  so **3h45 por mes**. Use o PC grande so quando precisar de forca
  total; para uso leve, crie um Codespace menor.
- E Linux, nao e Windows de verdade: nao roda programas `.exe`.

## Trocar a senha (importante)

O repositorio e publico, entao a senha que esta no arquivo de setup
fica visivel para quem abrir o repositorio. Assim que abrir o PC
pela primeira vez, troque a senha dentro dele:

1. Abra o terminal no desktop.
2. Rode: `bash ~/MeuPC/trocar-senha.sh`
3. Digite a nova senha (maximo 8 caracteres) e confirme.
4. Recarregue a pagina do desktop.

Essa troca so vale dentro do Codespace, nao vai para o GitHub.

## O que ja vem instalado

- Desktop XFCE + TigerVNC + noVNC (porta 6080, 1920x1080)
- Navegador Epiphany, gerenciador de arquivos Thunar
- Python 3.12, Node LTS, ffmpeg, imagemagick e ferramentas de build
- Pastas em `~/MeuPC`: Documentos, Downloads, Projetos, Anotacoes, Exportados
- Papel de parede azul em `~/Pictures/windows11.jpg`
