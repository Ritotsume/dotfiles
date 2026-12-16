-- Git integration

return {
  'lewis6991/gitsigns.nvim',
  lazy = false,
  -- next_hunk/prev_hunk/undo_stage_hunk estão depreciados: usar nav_hunk e
  -- stage_hunk (que agora alterna: chamar num hunk já em stage tira do stage).
  -- O antigo gS (undo stage) saiu porque colidia com o gS do treesj (split).
  keys = {
    { ']h', function() require('gitsigns').nav_hunk('next') end, desc = 'Próximo hunk' },
    { '[h', function() require('gitsigns').nav_hunk('prev') end, desc = 'Hunk anterior' },
    { 'gs', ':Gitsigns stage_hunk<CR>', mode = { 'n', 'x' }, desc = 'Stage/unstage hunk (ou seleção)' },
    { 'gp', ':Gitsigns preview_hunk<CR>', desc = 'Preview do hunk' },
    { 'gb', ':Gitsigns blame_line<CR>', desc = 'Blame da linha' },
    { 'ih', ':<C-u>Gitsigns select_hunk<CR>', mode = { 'o', 'x' }, desc = 'Hunk (text object)' },
    -- <leader>h = git/[h]unks
    { '<leader>hr', ':Gitsigns reset_hunk<CR>', mode = { 'n', 'x' }, desc = 'Descartar hunk' },
    { '<leader>hS', ':Gitsigns stage_buffer<CR>', desc = 'Stage do arquivo inteiro' },
    { '<leader>hR', ':Gitsigns reset_buffer<CR>', desc = 'Descartar mudanças do arquivo' },
    { '<leader>hd', ':Gitsigns diffthis<CR>', desc = 'Diff do arquivo' },
    { '<leader>hb', ':Gitsigns blame<CR>', desc = 'Blame do arquivo' },
    { '<leader>hg', ':Git<CR>', desc = 'Fugitive (status / commit)' },
  },
  opts = {
    preview_config = {
      border = { '', '', '', ' ' },
    },
    current_line_blame = true,
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
      delay = 1000,
      ignore_whitespace = false,
    },
    signs = {
      add          = { text = '│' },
      change       = { text = '│' },
      delete       = { text = '_' },
      topdelete    = { text = '‾' },
      changedelete = { text = '┄' },
      untracked    = { text = '┊' },
    },
  },
}
