# dotfiles

Configuração de zsh, Neovim, tmux, kitty, git e phpactor para Arch Linux, nativo ou no WSL2.
Baseado nos [dotfiles da Jess Archer](https://github.com/jessarcher/dotfiles).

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

- Projetos com PHP no Docker: para o nvim rodar o pint, o php-cs-fixer e o phpstan dentro do container ao salvar,
  crie um `.nvim.lua` na raiz do projeto (já ignorado pelo `gitignore_global`):

  ```lua
  vim.g.php_docker = { service = 'php' } -- nome do serviço no compose
  -- se o projeto não estiver no diretório padrão do container:
  -- vim.g.php_docker = { service = 'php', workdir = '/app' }
  ```

  Abra o nvim na raiz do projeto e aceite o arquivo com `:trust` quando ele pedir. O container precisa estar no ar.

## Tema no VS Code

Se o comando `code` existir, o `install` instala a extensão `vscode/orbita.vsix`. Para instalar à mão:

```sh
code --install-extension vscode/orbita.vsix
```

Depois escolha **Orbita** em *Preferences: Color Theme* (`Ctrl+K Ctrl+T`) e **Orbita Icons** em
*Preferences: File Icon Theme*. Os dois saem dos scripts em `vscode/scripts/`; para regerar e empacotar:

```sh
cd vscode/orbita-theme
python3 ../scripts/build-colors.py
python3 ../scripts/build-icons.py   # precisa de: pip install fonttools
npx @vscode/vsce package -o ../orbita.vsix
```

## Tema no COSMIC

O `install` não mexe no COSMIC. Para aplicar o orbita no desktop:

```sh
./cosmic/apply.sh
```

Ele roda `cosmic-settings appearance import`. Se a sua versão do COSMIC não tiver esse comando,
importe pela interface: **Configurações › Desktop › Aparência › Importar** e escolha `cosmic/orbita-theme.ron`.

> A importação substitui o tema escuro inteiro: fontes e tema de ícones voltam ao padrão do COSMIC.
> Ajuste-os de novo em Aparência depois, se tiver trocado.

No COSMIC Terminal: **Exibir › Esquemas de cores… › Importar** e escolha `cosmic/orbita-term.ron`.

Os dois arquivos saem da paleta do [orbita.nvim](https://github.com/Ritotsume/orbita.nvim):
fundo `#0c0d10`, painéis `#111318`, destaque ciano `#38d6ff`, sucesso `#86e5a8`,
aviso `#e6bc4f` e erro `#ff4f6d`. O terminal usa as mesmas cores 0–15 do `kitty/current-theme.conf`.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `zsh/` | `zshrc` (Oh My Zsh e os plugins zsh-autosuggestions e zsh-syntax-highlighting, instalados pelo pacman) |
| `nvim/` | Config do Neovim com lazy.nvim; um arquivo por plugin em `lua/user/plugins/` |
| `tmux/` | `tmux.conf` |
| `kitty/` | `kitty.conf` e o tema `current-theme.conf` (orbita) |
| `vscode/` | Tema de cores e de ícones orbita para o VS Code: a extensão em `orbita-theme/`, o pacote `orbita.vsix` e os geradores em `scripts/` |
| `cosmic/` | Tema orbita para o desktop COSMIC (`orbita-theme.ron`) e para o COSMIC Terminal (`orbita-term.ron`) |
| `git/` | `gitconfig` e `gitignore_global` |
| `phpactor/` | Config e templates de classe do phpactor |
| `scripts/` | `arch-setup.sh` (pacotes) e `t` (abre ou troca de sessão tmux por projeto, via fzf) |

## Atalhos do Neovim

Veja [`nvim/KEYMAPS.md`](nvim/KEYMAPS.md), ou aperte `<Space>` no nvim e espere o which-key.
