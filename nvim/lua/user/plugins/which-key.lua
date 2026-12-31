-- Mostra os atalhos disponíveis ao apertar um prefixo (<Space>, g, [, ], z, yo...).
-- Os nomes vêm do `desc` de cada keymap; aqui só nomeamos os grupos.

return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    preset = 'helix',
    delay = 300,
    spec = {
      { '<leader>c', group = 'código' },
      { '<leader>h', group = 'git / hunks' },
      { '<leader>i', group = 'IA / Claude' },
      { '<leader>p', group = 'phpactor' },
      { '<leader>s', group = 'buscar' },
      { '<leader>t', group = 'testes' },
      { '<leader>u', group = 'toggles' },
      { '<leader>w', proxy = '<C-w>', group = 'janelas' },
      { 'gr', group = 'LSP' },
      { 'yo', group = 'toggles (unimpaired)' },
    },
  },
  keys = {
    { '<leader>?', function() require('which-key').show({ global = false }) end, desc = 'Atalhos deste buffer' },
  },
}
