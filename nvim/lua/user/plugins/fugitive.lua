-- Git commands.

return {
  'tpope/vim-fugitive',
  dependencies = 'tpope/vim-rhubarb',
  lazy = false, -- `keys` tornaria o plugin lazy e :Git só existiria após o atalho
  keys = {
    -- Com range, o :GBrowse usa o hash do commit (permalink), não o branch.
    { '<leader>hy', '<cmd>.GBrowse!<CR>', desc = 'Copiar permalink do GitHub (linha)' },
    { '<leader>hy', ':GBrowse!<CR>', mode = 'x', desc = 'Copiar permalink do GitHub (seleção)' },
  },
}
