-- orbita: fundo grafite quase preto (na linha do Grok Night) com acentos de HUD.
-- Contraste (WCAG) sobre o fundo #0c0d10: texto 13.9:1, acentos entre 6.1 e 12.8:1,
-- comentário 3.8:1 (propositalmente discreto).
--
--   require('orbita').setup({ ... })  -- opcional
--   vim.cmd.colorscheme('orbita')

local M = {}

M.defaults = {
  transparent = false, -- usa o fundo do terminal no editor e nas sidebars
  italic = true,       -- itálico em comentários, $this, return, builtins...
  -- Altera a paleta antes de montar os grupos: function(colors) colors.cyan = '#00e5ff' end
  on_colors = nil,
  -- Altera/adiciona grupos depois de montados: function(hl, colors) hl.Comment = { fg = colors.gutter } end
  on_highlights = nil,
}

M.options = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.options = vim.tbl_deep_extend('force', vim.deepcopy(M.defaults), opts or {})
end

M.palette = {
  -- base grafite
  bg_deep   = '#08090b', -- sidebars, statusline, tabline
  bg        = '#0c0d10', -- editor
  bg_float  = '#111318', -- janelas flutuantes, menus
  bg_hl     = '#16181d', -- cursorline
  bg_sel    = '#1d2733', -- seleção visual
  bg_hud    = '#12303b', -- item selecionado em menus (ciano escuro)
  border    = '#23272f',
  border_hud = '#1d3540',

  -- texto
  fg        = '#d6dae2',
  fg_dim    = '#9aa1ad',
  comment   = '#666e7c',
  gutter    = '#3a3f4a',
  punct     = '#7c8494',

  -- acentos
  cyan      = '#38d6ff', -- funções, foco, elementos de HUD
  violet    = '#a78bfa', -- palavras-chave
  teal      = '#2ee6c5', -- tipos e classes
  mint      = '#86e5a8', -- strings
  magenta   = '#f472d0', -- números, booleanos, constantes
  orange    = '#ffa264', -- parâmetros
  prop      = '#9cc4ff', -- propriedades e campos
  amber     = '#c99a2e', -- pastas (amarelo escuro)
  amber_hi  = '#e6bc4f', -- pasta aberta, busca, avisos
  red       = '#ff4f6d', -- erros

  -- fundos de diff/diagnóstico
  red_bg    = '#2a1118',
  amber_bg  = '#2a2108',
  mint_bg   = '#0f2619',
  cyan_bg   = '#0b2530',
  violet_bg = '#1c1733',
  teal_bg   = '#0a2a25',
}


local function build(c)
  return {
    -- Editor ------------------------------------------------------------------
    Normal         = { fg = c.fg, bg = c.bg },
    NormalNC       = { fg = c.fg, bg = c.bg },
    NormalFloat    = { fg = c.fg, bg = c.bg_float },
    FloatBorder    = { fg = c.border_hud, bg = c.bg_float },
    FloatTitle     = { fg = c.cyan, bg = c.bg_float, bold = true },
    Cursor         = { fg = c.bg, bg = c.cyan },
    CursorLine     = { bg = c.bg_hl },
    CursorColumn   = { bg = c.bg_hl },
    ColorColumn    = { bg = c.bg_hl },
    LineNr         = { fg = c.gutter },
    LineNrAbove    = { fg = c.gutter },
    LineNrBelow    = { fg = c.gutter },
    CursorLineNr   = { fg = c.cyan, bold = true },
    SignColumn     = { bg = c.bg },
    FoldColumn     = { fg = c.gutter, bg = c.bg },
    Folded         = { fg = c.fg_dim, bg = c.bg_float },
    WinSeparator   = { fg = c.border_hud },
    VertSplit      = { link = 'WinSeparator' },
    EndOfBuffer    = { fg = c.bg },
    NonText        = { fg = c.gutter },
    Whitespace     = { fg = c.gutter },
    SpecialKey     = { fg = c.gutter },
    Conceal        = { fg = c.comment },
    Visual         = { bg = c.bg_sel },
    VisualNOS      = { bg = c.bg_sel },
    Search         = { fg = c.bg, bg = c.amber },
    IncSearch      = { fg = c.bg, bg = c.amber_hi, bold = true },
    CurSearch      = { link = 'IncSearch' },
    Substitute     = { fg = c.bg, bg = c.magenta },
    MatchParen     = { fg = c.cyan, bg = c.cyan_bg, bold = true },
    Directory      = { fg = c.amber },
    Title          = { fg = c.cyan, bold = true },
    Question       = { fg = c.cyan },
    MoreMsg        = { fg = c.cyan },
    ModeMsg        = { fg = c.fg_dim },
    MsgArea        = { fg = c.fg_dim, bg = c.bg_deep },
    ErrorMsg       = { fg = c.red },
    WarningMsg     = { fg = c.amber_hi },
    QuickFixLine   = { bg = c.bg_sel, bold = true },
    StatusLine     = { fg = c.fg_dim, bg = c.bg_deep },
    StatusLineNC   = { fg = c.comment, bg = c.bg_deep },
    TabLine        = { fg = c.comment, bg = c.bg_deep },
    TabLineFill    = { bg = c.bg_deep },
    TabLineSel     = { fg = c.fg, bg = c.bg },
    WinBar         = { fg = c.fg_dim, bg = c.bg },
    WinBarNC       = { fg = c.comment, bg = c.bg },
    Pmenu          = { fg = c.fg, bg = c.bg_float },
    PmenuSel       = { fg = c.cyan, bg = c.bg_hud, bold = true },
    PmenuSbar      = { bg = c.bg_float },
    PmenuThumb     = { bg = c.border_hud },
    PmenuKind      = { fg = c.teal, bg = c.bg_float },
    PmenuExtra     = { fg = c.comment, bg = c.bg_float },
    WildMenu       = { link = 'PmenuSel' },
    SpellBad       = { undercurl = true, sp = '#7f3a43' },
    SpellCap       = { undercurl = true, sp = c.gutter },
    SpellLocal     = { undercurl = true, sp = c.gutter },
    SpellRare      = { undercurl = true, sp = c.gutter },

    -- Sintaxe (grupos clássicos) ----------------------------------------------
    Comment        = { fg = c.comment, italic = true },
    Constant       = { fg = c.magenta },
    String         = { fg = c.mint },
    Character      = { fg = c.mint },
    Number         = { fg = c.magenta },
    Boolean        = { fg = c.magenta },
    Float          = { fg = c.magenta },
    Identifier     = { fg = c.fg },
    Function       = { fg = c.cyan },
    Statement      = { fg = c.violet },
    Conditional    = { fg = c.violet },
    Repeat         = { fg = c.violet },
    Label          = { fg = c.violet },
    Operator       = { fg = c.punct },
    Keyword        = { fg = c.violet },
    Exception      = { fg = c.violet },
    PreProc        = { fg = c.violet },
    Include        = { fg = c.violet },
    Define         = { fg = c.violet },
    Macro          = { fg = c.magenta },
    Type           = { fg = c.teal },
    StorageClass   = { fg = c.violet },
    Structure      = { fg = c.teal },
    Typedef        = { fg = c.teal },
    Special        = { fg = c.cyan },
    SpecialChar    = { fg = c.orange },
    Tag            = { fg = c.cyan },
    Delimiter      = { fg = c.punct },
    SpecialComment = { fg = c.comment, bold = true },
    Debug          = { fg = c.orange },
    Underlined     = { underline = true },
    Error          = { fg = c.red },
    Todo           = { fg = c.bg, bg = c.amber_hi, bold = true },
    Added          = { fg = c.mint },
    Changed        = { fg = c.cyan },
    Removed        = { fg = c.red },

    -- Treesitter ---------------------------------------------------------------
    ['@variable']                 = { fg = c.fg },
    ['@variable.builtin']         = { fg = c.violet, italic = true }, -- $this, self
    ['@variable.parameter']       = { fg = c.orange },
    ['@variable.member']          = { fg = c.prop },
    ['@property']                 = { fg = c.prop },
    ['@constant']                 = { fg = c.magenta },
    ['@constant.builtin']         = { fg = c.magenta, italic = true },
    ['@module']                   = { fg = c.fg_dim },                -- namespaces
    ['@string']                   = { fg = c.mint },
    ['@string.escape']            = { fg = c.orange },
    ['@string.regexp']            = { fg = c.orange },
    ['@string.special.url']       = { fg = c.cyan, underline = true },
    ['@number']                   = { fg = c.magenta },
    ['@boolean']                  = { fg = c.magenta },
    ['@type']                     = { fg = c.teal },
    ['@type.builtin']             = { fg = c.teal, italic = true },
    ['@type.definition']          = { fg = c.teal },
    ['@attribute']                = { fg = c.amber_hi },              -- #[Route], @decorators
    ['@function']                 = { fg = c.cyan },
    ['@function.builtin']         = { fg = c.cyan, italic = true },
    ['@function.call']            = { fg = c.cyan },
    ['@function.method']          = { fg = c.cyan },
    ['@function.method.call']     = { fg = c.cyan },
    ['@constructor']              = { fg = c.teal },
    ['@keyword']                  = { fg = c.violet },
    ['@keyword.function']         = { fg = c.violet },
    ['@keyword.return']           = { fg = c.violet, italic = true },
    ['@keyword.import']           = { fg = c.violet },
    ['@keyword.modifier']         = { fg = c.violet },
    ['@operator']                 = { fg = c.punct },
    ['@punctuation']              = { fg = c.punct },
    ['@punctuation.bracket']      = { fg = c.punct },
    ['@punctuation.delimiter']    = { fg = c.punct },
    ['@punctuation.special']      = { fg = c.cyan },
    ['@comment']                  = { link = 'Comment' },
    ['@comment.documentation']    = { fg = c.comment, italic = true },
    ['@comment.error']            = { fg = c.bg, bg = c.red, bold = true },
    ['@comment.warning']          = { fg = c.bg, bg = c.amber_hi, bold = true },
    ['@comment.todo']             = { link = 'Todo' },
    ['@comment.note']             = { fg = c.bg, bg = c.cyan, bold = true },
    ['@tag']                      = { fg = c.cyan },
    ['@tag.builtin']              = { fg = c.cyan },
    ['@tag.attribute']            = { fg = c.teal, italic = true },
    ['@tag.delimiter']            = { fg = c.punct },
    ['@markup.heading']           = { fg = c.cyan, bold = true },
    ['@markup.strong']            = { bold = true },
    ['@markup.italic']            = { italic = true },
    ['@markup.link']              = { fg = c.cyan },
    ['@markup.link.url']          = { fg = c.cyan, underline = true },
    ['@markup.raw']               = { fg = c.mint },
    ['@markup.list']              = { fg = c.violet },
    ['@diff.plus']                = { fg = c.mint },
    ['@diff.minus']               = { fg = c.red },
    ['@diff.delta']               = { fg = c.cyan },

    -- LSP (semantic tokens) ------------------------------------------------
    ['@lsp.type.class']           = { link = '@type' },
    ['@lsp.type.interface']       = { fg = c.teal, italic = true },
    ['@lsp.type.enum']            = { link = '@type' },
    ['@lsp.type.enumMember']      = { link = '@constant' },
    ['@lsp.type.namespace']       = { link = '@module' },
    ['@lsp.type.parameter']       = { link = '@variable.parameter' },
    ['@lsp.type.property']        = { link = '@property' },
    ['@lsp.type.method']          = { link = '@function.method' },
    ['@lsp.type.function']        = { link = '@function' },
    ['@lsp.type.variable']        = {}, -- deixa o treesitter decidir
    ['@lsp.mod.deprecated']       = { strikethrough = true },
    LspReferenceText              = { bg = c.bg_sel },
    LspReferenceRead              = { bg = c.bg_sel },
    LspReferenceWrite             = { bg = c.bg_sel, underline = true },
    LspInlayHint                  = { fg = c.gutter, italic = true },
    LspSignatureActiveParameter   = { fg = c.orange, bold = true },

    -- Diagnósticos -----------------------------------------------------------
    DiagnosticError            = { fg = c.red },
    DiagnosticWarn             = { fg = c.amber_hi },
    DiagnosticInfo             = { fg = c.cyan },
    DiagnosticHint             = { fg = c.teal },
    DiagnosticOk               = { fg = c.mint },
    DiagnosticVirtualTextError = { fg = c.red, bg = c.red_bg },
    DiagnosticVirtualTextWarn  = { fg = c.amber_hi, bg = c.amber_bg },
    DiagnosticVirtualTextInfo  = { fg = c.cyan, bg = c.cyan_bg },
    DiagnosticVirtualTextHint  = { fg = c.teal, bg = c.cyan_bg },
    DiagnosticUnderlineError   = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn    = { undercurl = true, sp = c.amber_hi },
    DiagnosticUnderlineInfo    = { undercurl = true, sp = c.cyan },
    DiagnosticUnderlineHint    = { undercurl = true, sp = c.teal },
    DiagnosticUnnecessary      = { fg = c.comment },

    -- Diff / git ---------------------------------------------------------------
    DiffAdd                = { bg = c.mint_bg },
    DiffChange             = { bg = c.cyan_bg },
    DiffDelete             = { fg = c.red, bg = c.red_bg },
    DiffText               = { bg = '#14475a' },
    GitSignsAdd            = { fg = c.mint },
    GitSignsChange         = { fg = c.cyan },
    GitSignsDelete         = { fg = c.red },
    GitSignsCurrentLineBlame = { fg = c.gutter, italic = true },

    -- Telescope --------------------------------------------------------------
    TelescopeNormal        = { fg = c.fg, bg = c.bg_float },
    TelescopeBorder        = { fg = c.border_hud, bg = c.bg_float },
    TelescopePromptNormal  = { fg = c.fg, bg = c.bg_hl },
    TelescopePromptBorder  = { fg = c.bg_hl, bg = c.bg_hl },
    TelescopePromptPrefix  = { fg = c.cyan, bg = c.bg_hl },
    TelescopePromptTitle   = { fg = c.bg, bg = c.cyan, bold = true },
    TelescopePreviewTitle  = { fg = c.bg, bg = c.teal, bold = true },
    TelescopeResultsTitle  = { fg = c.bg_float, bg = c.bg_float },
    TelescopeSelection     = { fg = c.cyan, bg = c.bg_hud, bold = true },
    TelescopeSelectionCaret = { fg = c.cyan, bg = c.bg_hud },
    TelescopeMatching      = { fg = c.amber_hi, bold = true },

    -- Árvore de arquivos: pastas em amarelo escuro ---------------------------
    NeoTreeNormal          = { fg = c.fg_dim, bg = c.bg_deep },
    NeoTreeNormalNC        = { fg = c.fg_dim, bg = c.bg_deep },
    NeoTreeWinSeparator    = { fg = c.border_hud, bg = c.bg_deep },
    NeoTreeEndOfBuffer     = { fg = c.bg_deep, bg = c.bg_deep },
    NeoTreeDirectoryIcon   = { fg = c.amber },
    NeoTreeDirectoryName   = { fg = c.amber },
    NeoTreeRootName        = { fg = c.amber_hi, bold = true },
    NeoTreeFileName        = { fg = c.fg_dim },
    NeoTreeFileNameOpened  = { fg = c.fg, bold = true },
    NeoTreeIndentMarker    = { fg = c.border },
    NeoTreeExpander        = { fg = c.gutter },
    NeoTreeGitAdded        = { fg = c.mint },
    NeoTreeGitModified     = { fg = c.cyan },
    NeoTreeGitDeleted      = { fg = c.red },
    NeoTreeGitUntracked    = { fg = c.teal, italic = true },
    NeoTreeGitConflict     = { fg = c.red, bold = true },
    NeoTreeCursorLine      = { bg = c.bg_hl },
    NeoTreeFloatBorder     = { link = 'FloatBorder' },
    NeoTreeTitleBar        = { fg = c.bg, bg = c.cyan },
    OilDir                 = { fg = c.amber, bold = true },
    OilDirIcon             = { fg = c.amber },
    MiniIconsAzure         = { fg = c.cyan },
    MiniIconsYellow        = { fg = c.amber },

    -- Abas do neo-tree (source selector: Files / Buffers / Git) ---------------
    -- A aba ativa "acende" em ciano; as inativas são placas escuras inclinadas.
    NeoTreeTabActive              = { fg = c.cyan, bg = c.bg_hud, bold = true },
    NeoTreeTabInactive            = { fg = c.punct, bg = c.bg_float },
    NeoTreeTabSeparatorActive     = { fg = c.bg_hud, bg = c.bg_deep },
    NeoTreeTabSeparatorInactive   = { fg = c.bg_float, bg = c.bg_deep },
    NeoTreeTabBackground          = { bg = c.bg_deep }, -- use em source_selector.highlight_background

    -- Completion (nvim-cmp) ----------------------------------------------------
    CmpItemAbbrMatch       = { fg = c.cyan, bold = true },
    CmpItemAbbrMatchFuzzy  = { fg = c.cyan },
    CmpItemAbbrDeprecated  = { fg = c.comment, strikethrough = true },
    CmpItemKindFunction    = { fg = c.cyan },
    CmpItemKindMethod      = { fg = c.cyan },
    CmpItemKindClass       = { fg = c.teal },
    CmpItemKindInterface   = { fg = c.teal },
    CmpItemKindVariable    = { fg = c.fg },
    CmpItemKindProperty    = { fg = c.prop },
    CmpItemKindField       = { fg = c.prop },
    CmpItemKindKeyword     = { fg = c.violet },
    CmpItemKindSnippet     = { fg = c.magenta },
    CmpItemKindConstant    = { fg = c.magenta },
    CmpItemKindFolder      = { fg = c.amber },

    -- Outros plugins da config --------------------------------------------------
    WhichKey               = { fg = c.cyan },
    WhichKeyGroup          = { fg = c.violet },
    WhichKeyDesc           = { fg = c.fg_dim },
    WhichKeySeparator      = { fg = c.gutter },
    WhichKeyNormal         = { bg = c.bg_float },
    WhichKeyBorder         = { link = 'FloatBorder' },
    IblIndent              = { fg = '#16181d' },
    IblScope               = { fg = c.border_hud },
    Floaterm               = { bg = c.bg_float },
    FloatermBorder         = { fg = c.border_hud, bg = c.bg_float },
    CopilotSuggestion      = { fg = c.gutter, italic = true },
    LazyNormal             = { bg = c.bg_float },
    MasonNormal            = { bg = c.bg_float },
  }

end

-- Paleta já com o on_colors aplicado (usada pelo tema do lualine e por quem quiser).
function M.colors()
  local c = vim.deepcopy(M.palette)
  if M.options.on_colors then M.options.on_colors(c) end
  return c
end

function M.load()
  local opts = M.options
  local c = M.colors()

  vim.cmd('highlight clear')
  if vim.fn.exists('syntax_on') == 1 then vim.cmd('syntax reset') end
  vim.o.termguicolors = true
  vim.o.background = 'dark'
  vim.g.colors_name = 'orbita'

  local hl = build(c)

  if opts.transparent then
    for _, name in ipairs({ 'Normal', 'NormalNC', 'SignColumn', 'FoldColumn', 'EndOfBuffer',
      'NeoTreeNormal', 'NeoTreeNormalNC', 'NeoTreeEndOfBuffer', 'MsgArea' }) do
      if hl[name] then hl[name].bg = 'NONE' end
    end
    hl.EndOfBuffer.fg = 'NONE'
  end

  if not opts.italic then
    for _, spec in pairs(hl) do spec.italic = nil end
  end

  if opts.on_highlights then opts.on_highlights(hl, c) end

  for name, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  -- Cores do :terminal e do floaterm
  local term = {
    c.bg_hl, c.red, c.mint, c.amber_hi, c.prop, c.violet, c.cyan, c.fg_dim,
    c.gutter, c.red, c.mint, c.amber_hi, c.prop, c.magenta, c.teal, c.fg,
  }
  for i, color in ipairs(term) do
    vim.g['terminal_color_' .. (i - 1)] = color
  end
end

return M
