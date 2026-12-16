-- Color scheme

return {
  'Ritotsume/orbita.nvim',
  lazy = false,
  priority = 1000, -- carrega antes dos outros plugins
  opts = {
    transparent = false,
    italic = true,
    -- Grupos que só esta config usa (bufferline.lua)
    on_highlights = function(hl, c)
      hl.BufferlineInactive = { bg = c.bg_deep }
      hl.StatusLineComment = { fg = c.comment, bg = c.bg_deep }
    end,
  },
  config = function(_, opts)
    require('orbita').setup(opts)
    vim.cmd.colorscheme('orbita')
  end,
}
