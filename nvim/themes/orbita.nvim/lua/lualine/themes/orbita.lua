-- Tema do lualine para o orbita. Uso: options = { theme = 'orbita' } (ou 'auto').
-- Cada modo tem a sua cor de "HUD": a seção A acende, a B fica com o tom escuro da mesma cor.

local c = require('orbita').colors()

local function mode(accent, tint)
  return {
    a = { fg = c.bg_deep, bg = accent, gui = 'bold' },
    b = { fg = accent, bg = tint },
    c = { fg = c.fg_dim, bg = c.bg_deep },
  }
end

return {
  normal   = mode(c.cyan, c.bg_hud),
  insert   = mode(c.mint, c.mint_bg),
  visual   = mode(c.violet, c.violet_bg),
  replace  = mode(c.red, c.red_bg),
  command  = mode(c.amber_hi, c.amber_bg),
  terminal = mode(c.teal, c.teal_bg),
  inactive = {
    a = { fg = c.comment, bg = c.bg_deep },
    b = { fg = c.comment, bg = c.bg_deep },
    c = { fg = c.comment, bg = c.bg_deep },
  },
}
