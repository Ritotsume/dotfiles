# dotfiles

Configuração de zsh, Neovim, tmux, kitty, git e phpactor para Arch Linux, nativo ou no WSL2.

## Instalação

1. Clone o repositório em qualquer pasta. O `install` usa o caminho onde ele estiver.
2. Instale os pacotes:

   ```sh
   ./scripts/arch-setup.sh
   ```

   Ele instala os pacotes via pacman, liga o docker, coloca seu usuário no grupo `docker` e troca o shell padrão para zsh.
   Fora do WSL, instala também kitty, xclip e discord. No WSL, o docker precisa de `systemd=true` em `/etc/wsl.conf`.

3. Crie os links:

   ```sh
   ./install
   ```

   > **Atenção:** o `install` substitui o `~/.zshrc`, o `~/.tmux.conf`, o `~/.gitconfig`
   > e o `~/.gitignore_global`, e **apaga** `~/.config/nvim`, `~/.config/kitty` e
   > `~/.config/phpactor` antes de criar os links. Faça backup do que não estiver neste repositório.

   Se ainda não existir, o Oh My Zsh também é instalado.

   O `~/.gitconfig` vira um link para `git/gitconfig`. Nome e e-mail ficam em
   `~/.gitconfig_local`, fora do repositório: na primeira execução o `install` copia
   para ele os que estiverem no `~/.gitconfig` atual. Para mudá-los, use `--file`,
   porque `git config --global` grava no arquivo do repositório:

   ```sh
   git config --file ~/.gitconfig_local user.name "Seu Nome"
   git config --file ~/.gitconfig_local user.email "voce@exemplo.com"
   ```

## Pós-instalação

- Copie os diretórios `~/.ssh` e `~/.gnupg` da máquina anterior.
- Abra o `nvim`: o lazy.nvim, os plugins, os servidores LSP (Mason) e os parsers do treesitter se instalam sozinhos na primeira vez.
  Os parsers precisam de `tree-sitter-cli` e de um compilador C, que o `arch-setup.sh` já instala.
  Para usar exatamente as versões do `nvim/lazy-lock.json`, rode `:Lazy restore`. Depois, confira com `:checkhealth`.
- Variáveis por máquina vão no `~/.zshenv`, que não faz parte deste repositório:

  ```sh
  export PROJECTS_DIR=~/Code          # padrão: ~/projects (cdpath e scripts/t)
  export ANDROID_HOME=~/Android/Sdk   # só onde houver Android SDK
  ```

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `zsh/` | `zshrc` (Oh My Zsh e os plugins zsh-autosuggestions e zsh-syntax-highlighting, instalados pelo pacman) |
| `nvim/` | Config do Neovim com lazy.nvim; um arquivo por plugin em `lua/user/plugins/` |
| `tmux/` | `tmux.conf` |
| `kitty/` | `kitty.conf` e o tema `current-theme.conf` (orbita) |
| `git/` | `gitconfig` e `gitignore_global` |
| `phpactor/` | Config e templates de classe do phpactor |
| `scripts/` | `arch-setup.sh` (pacotes) e `t` (abre ou troca de sessão tmux por projeto, via fzf) |
| `.archive/` | Configs antigas, fora de uso, guardadas só como referência |

## Atalhos do Neovim

Veja [`nvim/KEYMAPS.md`](nvim/KEYMAPS.md), ou aperte `<Space>` no nvim e espere o which-key.
