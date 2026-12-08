# Meu PC Linux no navegador (Ubuntu + XFCE)

Este repositório configura um ambiente Linux Ubuntu 24.04 com desktop XFCE, acessível pelo navegador em um GitHub Codespace. A interface pode lembrar um desktop tradicional, mas **isto é Linux, não Windows**: não é uma instalação do Windows e não executa programas `.exe` do Windows de forma nativa.

## Criar e abrir um Codespace

1. No GitHub, confira manualmente a lista de Codespaces existentes na sua conta. **Não apague instâncias antigas** para seguir estas instruções; confirme antes se alguma ainda é necessária.
2. Neste repositório, escolha **Code > Codespaces > Create codespace on main**. Selecione uma máquina com pelo menos **2 CPUs e 4 GB de memória** (a configuração deste projeto pede esse mínimo). A disponibilidade e os tamanhos oferecidos dependem da conta e do GitHub.
3. Aguarde a preparação do ambiente. O desktop é servido pelo noVNC na porta **6080**; abra essa porta no painel **Ports** do Codespace, se o navegador não abrir automaticamente.
4. Mantenha a porta **6080 privada**. Não a altere para pública e não encaminhe a porta **5901**; o acesso previsto é somente pelo noVNC em 6080.
5. Para consultar a senha VNC individual deste Codespace, abra o terminal e rode:

   ```bash
   bash ~/MeuPC/ver-senha.sh
   ```

   Use a senha exibida para entrar no desktop. Ela é específica do ambiente; não compartilhe nem publique essa informação.

## Segurança e reconstrução

Uma senha VNC compartilhada antiga foi exposta no histórico do repositório. **Não a reutilize.** Use somente a senha individual consultada pelo comando acima. Este README não inclui a senha antiga.

Antes de reconstruir um Codespace, faça cópia de segurança do que precisar. Arquivos fora de `/workspaces` podem não sobreviver à reconstrução ou à remoção do ambiente; salve seus arquivos importantes no repositório/workspace ou em outro local seguro antes de prosseguir. A criação destas instruções não apaga nem altera Codespaces já existentes.

## Recursos e custos

A configuração solicita uma máquina mínima de **2 CPUs, 4 GB de memória e 32 GB de armazenamento**. O custo real e a disponibilidade dependem do plano, da região, do tipo/duração da máquina e das cotas e políticas atuais do GitHub. O uso pode consumir cotas incluídas e gerar cobrança; **não há garantia de que será gratuito**. Confira a página de faturamento e os limites da sua conta antes de criar ou manter o Codespace ligado.

## Componentes do ambiente

- Ubuntu 24.04 com desktop XFCE, TigerVNC e noVNC (acesso pelo navegador na porta 6080)
- Navegador Epiphany e gerenciador de arquivos Thunar
- Python 3.12, Node LTS, ffmpeg, ImageMagick e ferramentas de build
- Pastas de trabalho em `~/MeuPC`: Documentos, Downloads, Projetos, Anotações e Exportados
- Papel de parede em `~/Pictures/windows11.jpg`
