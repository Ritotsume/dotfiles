local augroup = function(name)
  return vim.api.nvim_create_augroup('user_' .. name, { clear = true })
end

vim.api.nvim_create_autocmd('TermOpen', {
  group = augroup('term'),
  command = 'setlocal nospell',
})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'highlight when yanking text',
  group = augroup('highlight_yank'),
  callback = function()
    vim.hl.on_yank({ timeout = 100 }) -- vim.highlight foi renomeado para vim.hl no 0.11
  end,
})

-- Recarrega arquivos alterados fora do nvim (git checkout, composer, php-cs-fixer...).
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'TermClose', 'TermLeave' }, {
  group = augroup('checktime'),
  callback = function()
    if vim.o.buftype ~= 'nofile' then
      vim.cmd('checktime')
    end
  end,
})

-- Redistribui as splits quando a janela do terminal muda de tamanho.
vim.api.nvim_create_autocmd('VimResized', {
  group = augroup('resize_splits'),
  command = 'tabdo wincmd =',
})

-- Fecha janelas "auxiliares" com q.
vim.api.nvim_create_autocmd('FileType', {
  group = augroup('close_with_q'),
  pattern = { 'help', 'qf', 'man', 'checkhealth', 'lspinfo', 'git', 'fugitiveblame' },
  callback = function(args)
    vim.bo[args.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<CR>', { buffer = args.buf, silent = true, nowait = true, desc = 'Fechar janela' })
  end,
})

-- Diagnósticos. O virtual_text vem desligado por padrão desde o Neovim 0.11.
vim.diagnostic.config({
  severity_sort = true,
  virtual_text = true,
  float = { border = 'rounded', source = 'if_many' },
  jump = {
    -- [d / ]d abrem o float do diagnóstico ao pular (substitui o antigo `float = true`)
    on_jump = function(diagnostic, bufnr)
      if not diagnostic then return end
      vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
    end,
  },
})
