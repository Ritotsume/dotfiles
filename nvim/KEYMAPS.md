# Atalhos do nvim

`<leader>` = **Espaço**. Aperte `<Space>` (ou `g`, `[`, `]`, `z`, `yo`) e espere:
o which-key mostra o que vem depois. `<leader>?` mostra só os atalhos do buffer atual.

Marcados com **(nativo)** vêm do próprio Neovim 0.11+, sem plugin.

## Arquivos, buffers e janelas

| Atalho | Ação |
|---|---|
| `<leader>f` / `<leader>F` | Buscar arquivo / incluindo ignorados |
| `<leader>b` | Buffers abertos |
| `<leader>so` | Arquivos recentes do projeto |
| `<leader>n` | Árvore de arquivos (neo-tree) |
| `-` | Diretório do arquivo atual (oil, edita como texto) |
| `<leader>a` / `<leader>A` | Classe ↔ teste (projectionist) / em split vertical |
| `[b` / `]b` | Buffer anterior / próximo **(nativo)** |
| `<leader>q` / `<leader>Q` / `<leader>o` | Fechar buffer / todos / os outros |
| `<C-h/j/k/l>` | Navegar entre splits e panes do tmux |
| `<leader>w` + tecla | Comandos de janela (`<C-w>`): `v` split, `s` split horizontal, `=` igualar, `o` só esta |
| `<C-Setas>` | Redimensionar split |
| `<leader>x` | Abrir arquivo no programa padrão |
| `<F1>` | Terminal flutuante |
| `<Esc><Esc>` | Sair do modo terminal |

## Busca

| Atalho | Ação |
|---|---|
| `<leader>g` / `<leader>G` | Grep no projeto / incluindo ignorados (`<C-k>` põe aspas, `<C-Space>` refina) |
| `<leader>sw` | Grep da palavra sob o cursor (ou seleção) |
| `<leader>s/` | Buscar dentro do buffer |
| `<leader>ss` / `<leader>sS` | Símbolos do arquivo / do projeto (achar classe ou método pelo nome) |
| `<leader>sd` | Diagnósticos do projeto |
| `<leader>sr` | Retomar a última busca, onde parou |
| `<leader>sh` / `<leader>sk` / `<leader>sc` | Help / atalhos / comandos |
| `<leader>sq` | Quickfix no Telescope |
| `[q` / `]q` | Item anterior / próximo do quickfix **(nativo)** |
| `n` / `N` | Próximo / anterior resultado, centralizado |

## LSP (intelephense, vtsls, etc.)

| Atalho | Ação |
|---|---|
| `gd` / `gD` | Definição / declaração |
| `grr` | Referências **(nativo, com UI do Telescope)** |
| `gri` | Implementações **(nativo, com UI do Telescope)** |
| `grt` | Definição do tipo **(nativo, com UI do Telescope)** |
| `grn` ou `<leader>rn` | Renomear **(nativo)** |
| `gra` ou `ga` | Code action, também com seleção **(nativo)** |
| `gO` | Outline do arquivo **(nativo)** |
| `K` | Hover (documentação) |
| `<C-s>` (insert) | Assinatura da função **(nativo)** |
| `[d` / `]d` | Diagnóstico anterior / próximo, já abre o detalhe **(nativo)** |
| `<leader>d` / `<leader>D` | Detalhe do diagnóstico / lista do buffer |
| `<leader>cf` | Formatar arquivo ou seleção (conform) |

## PHP (phpactor, só em `.php`)

| Atalho | Ação |
|---|---|
| `<leader>pm` | Menu de contexto (tem tudo) |
| `<leader>pn` | Nova classe |
| `<leader>pi` / `<leader>pI` | Importar classe sob o cursor / todas as faltantes |
| `<leader>pe` | Expandir nome para FQCN |
| `<leader>pt` | Transformações (completar construtor, implementar contratos...) |
| `<leader>pv` | Alternar visibilidade |
| `<leader>pa` / `<leader>pA` | Gerar getters / setters |
| `<leader>pc` | Extrair constante |
| `<leader>pE` (visual) | Extrair método |
| `<leader>px` (visual) | Extrair expressão para variável |
| `<leader>pM` / `<leader>pC` | Mover / copiar classe (atualiza namespace e referências) |
| `<leader>py` | Copiar FQCN da classe atual |

## Testes (vim-test)

| Atalho | Ação |
|---|---|
| `<leader>tn` / `<leader>tf` / `<leader>ts` | Teste mais próximo / arquivo / suíte |
| `<leader>tl` / `<leader>tv` | Repetir último / abrir último arquivo testado |

## Git

| Atalho | Ação |
|---|---|
| `[h` / `]h` | Hunk anterior / próximo |
| `gs` | Stage ou unstage do hunk (ou da seleção) |
| `gp` / `gb` | Preview do hunk / blame da linha |
| `ih` | Text object de hunk: `dih`, `vih`... |
| `<leader>hr` / `<leader>hR` | Descartar hunk / arquivo |
| `<leader>hS` | Stage do arquivo |
| `<leader>hd` / `<leader>hb` | Diff / blame do arquivo |
| `<leader>hs` / `<leader>hl` | Arquivos alterados / commits do arquivo |
| `<leader>hg` | Fugitive (`:Git`), para commit, push etc. |
| `<leader>hy` | Copiar permalink do GitHub da linha ou seleção (commit precisa estar no remoto) |

## Edição

| Atalho | Ação |
|---|---|
| `if` `af` / `ic` `ac` / `ia` `aa` | Text objects: função / classe / parâmetro (`daf`, `vic`, `cia`...) |
| `]m` / `[m` | Próxima / anterior função ou método |
| `gS` / `gJ` | Quebrar / juntar array ou argumentos (treesj) |
| `gc{motion}` / `gcc` / `gcap` | Comentar |
| `cs"'` / `ds(` / `ysiw"` | Trocar / remover / adicionar delimitador (surround) |
| `<A-j>` / `<A-k>` | Mover linha ou seleção |
| `;;` / `,,` (insert) | `;` ou `,` no fim da linha |
| `J` | Juntar linhas sem mover o cursor |
| `p` (visual) | Colar sem perder o registro |
| `z=` | Sugestões de ortografia (Telescope) |
| `za` / `zc` / `zo` / `zM` / `zR` | Folds via treesitter (abrem todos expandidos) |
| `<M-CR>` (insert) | Aceitar sugestão do Copilot |
| `<M-]>` / `<M-[>` / `<M-Right>` (insert) | Copilot: próxima / anterior / aceitar só uma palavra |

## Claude Code (claudecode.nvim)

| Atalho | Ação |
|---|---|
| `<leader>ic` / `<leader>if` | Abrir/fechar Claude (split à direita) / focar a janela dele |
| `<leader>ir` / `<leader>iC` | Retomar uma sessão anterior / continuar a última |
| `<leader>im` | Escolher o modelo |
| `<leader>is` (visual) | Enviar a seleção, com arquivo e linhas |
| `<leader>is` (neo-tree, oil) | Adicionar o arquivo sob o cursor ao contexto |
| `<leader>ib` | Adicionar o buffer atual ao contexto |
| `<leader>ia` / `<leader>id` | Aceitar / recusar o diff proposto pelo Claude |

## Toggles

| Atalho | Ação |
|---|---|
| `<leader>ud` | Diagnóstico como texto no fim da linha ↔ linhas virtuais |
| `<leader>uh` | Inlay hints (tipos de parâmetros) |
| `<leader>uf` | Formatar ao salvar (on/off) |
| `yos` `yow` `yor` `yon` `yoh` `yol` | Spell / wrap / relativenumber / number / hlsearch / list (unimpaired) |
