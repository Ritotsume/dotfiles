-- Atalhos gerais (sem dependência de plugin).
-- Atalhos de plugins ficam no spec de cada plugin, em lua/user/plugins/.
-- Lista completa e organizada: KEYMAPS.md (ou <Space> e espere: which-key).

-- Space is my leader.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = vim.keymap.set

-- Clear search highlighting.
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnósticos: [d / ]d / [D / ]D e <C-w>d já são nativos no Neovim 0.11+.
map('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Diagnóstico da linha' })
map('n', '<leader>D', vim.diagnostic.setloclist, { desc = 'Diagnósticos do buffer (loclist)' })

-- Allow gf to open non-existent files.
map('', 'gf', ':edit <cfile><CR>')

-- Reselect visual selection after indenting.
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Maintain the cursor position when yanking a visual selection.
-- http://ddrscott.github.io/blog/2016/yank-without-jank/
map('v', 'y', 'myy`y')
map('v', 'Y', 'myY`y')

-- When text is wrapped, move by terminal rows, not lines, unless a count is provided.
map('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true })
map('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true })

-- Paste replace visual selection without copying it.
map('v', 'p', '"_dP')

-- Mantém o resultado da busca no centro da tela (e abre folds).
map('n', 'n', 'nzzzv', { desc = 'Próximo resultado (centralizado)' })
map('n', 'N', 'Nzzzv', { desc = 'Resultado anterior (centralizado)' })

-- J sem mover o cursor para o fim da linha.
map('n', 'J', 'mzJ`z', { desc = 'Juntar linhas (cursor fixo)' })

-- Easy insertion of a trailing ; or , from insert mode.
map('i', ';;', '<Esc>A;<Esc>')
map('i', ',,', '<Esc>A,<Esc>')

-- Abre o arquivo atual no programa padrão (vim.ui.open trata espaços no caminho).
map('n', '<leader>x', function() vim.ui.open(vim.fn.expand('%:p')) end, { desc = 'Abrir no programa padrão' })

-- Disable annoying command line thing.
map('n', 'q:', ':q<CR>')

-- Sai do modo terminal com Esc duplo.
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Sair do modo terminal' })

-- Resize with arrows.
map('n', '<C-Up>', ':resize +2<CR>')
map('n', '<C-Down>', ':resize -2<CR>')
map('n', '<C-Left>', ':vertical resize -2<CR>')
map('n', '<C-Right>', ':vertical resize +2<CR>')

-- Move text up and down
map('i', '<A-j>', '<Esc>:move .+1<CR>==gi')
map('i', '<A-k>', '<Esc>:move .-2<CR>==gi')
map('n', '<A-j>', ':move .+1<CR>==')
map('n', '<A-k>', ':move .-2<CR>==')
map('v', '<A-j>', ":move '>+1<CR>gv=gv")
map('v', '<A-k>', ":move '<-2<CR>gv=gv")

-- Toggles que o vim-unimpaired não cobre (ele já dá yos, yow, yor, yon, yoh...).
map('n', '<leader>ud', function()
  local cfg = vim.diagnostic.config() or {}
  local lines = not cfg.virtual_lines
  vim.diagnostic.config({
    virtual_lines = lines and { current_line = true } or false,
    virtual_text = not lines,
  })
end, { desc = 'Diagnóstico: texto ↔ linhas virtuais' })

map('n', '<leader>uh', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = 'Inlay hints (buffer)' })

map('n', '<leader>uf', function()
  vim.g.disable_autoformat = not vim.g.disable_autoformat
  vim.notify('Formatar ao salvar: ' .. (vim.g.disable_autoformat and 'OFF' or 'ON'))
end, { desc = 'Formatar ao salvar (on/off)' })
