-- Split arrays and methods onto multiple lines, or join them back up.

return {
  'Wansmer/treesj',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  keys = {
    { 'gJ', function() require('treesj').join() end, desc = 'Juntar array/argumentos' },
    { 'gS', function() require('treesj').split() end, desc = 'Quebrar array/argumentos' },
  },
  opts = {
    use_default_keymaps = false,
  },
}
