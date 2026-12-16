-- Close buffers without closing the split window.

return {
  'famiu/bufdelete.nvim',
  keys = {
    { '<Leader>q', '<cmd>Bdelete<CR>', desc = 'Fechar buffer' },
    { '<Leader>Q', '<cmd>bufdo Bdelete<CR>', desc = 'Fechar todos os buffers' },
    { '<Leader>o', '<cmd>BufferLineCloseOthers<CR>', desc = 'Fechar os outros buffers' },
  },
}
