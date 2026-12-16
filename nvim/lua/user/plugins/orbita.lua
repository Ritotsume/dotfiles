-- Color scheme (tema próprio, em themes/orbita.nvim)

return {
  dir = vim.fn.stdpath('config') .. '/themes/orbita.nvim',
  name = 'orbita',
  lazy = false,
  priority = 1000, -- carrega antes dos outros plugins
  opts = {
    transparent = false,
    italic = true,
    -- on_colors = function(colors) end,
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
