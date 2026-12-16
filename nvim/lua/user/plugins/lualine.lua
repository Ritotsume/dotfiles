-- Status line no estilo HUD (combina com o tema orbita, mas funciona com qualquer tema).
--
-- [󰀘 NOR] 󰉋 projeto  main │ src/Service/OrderService.php ● +3 ~1 │    󰑋 REC @q    │ 󰉼 pint │ 󰘚 intelephense │ php │ ␠4 [12:5 ▆]
-- Itens secundários somem em telas estreitas (veja wide()), nesta ordem:
-- formatador (<140 colunas), projeto (<130), LSP (<120), branch e filetype (<100).

local function refresh()
  vim.schedule(function() pcall(function() require('lualine').refresh() end) end)
end

-- Cache por buffer para componentes mais caros; limpo em BufEnter/FileType/LspAttach.
local caches = {}
local function cache(fn)
  local values = {}
  table.insert(caches, function() values = {} end)
  return function()
    local buf = vim.api.nvim_get_current_buf()
    if values[buf] == nil then values[buf] = fn(buf) end
    return values[buf]
  end
end

-- Componentes secundários só aparecem se a tela for larga o bastante,
-- para o nome do arquivo nunca ser cortado.
local function wide(cols)
  return function() return vim.o.columns >= cols end
end

-- Seção A: rótulo curto de 3 letras com o ícone de órbita.
local function mode(str)
  return '󰀘 ' .. str:sub(1, 3)
end

-- Nome do projeto (pasta raiz atual).
local function project()
  return '󰉋 ' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
end

-- Gravação de macro. Com cmdheight = 0 o "recording @q" nativo fica invisível.
local function recording()
  local reg = vim.fn.reg_recording()
  return reg ~= '' and ('󰑋 REC @' .. reg) or ''
end

-- Progresso do LSP (ex.: intelephense indexando o projeto).
local lsp_progress = {}
local function on_lsp_progress(ev)
  local value = ev.data.params.value or {}
  local client = vim.lsp.get_client_by_id(ev.data.client_id)
  if value.kind == 'end' or not client then
    lsp_progress[ev.data.client_id] = nil
  else
    local prev = lsp_progress[ev.data.client_id] or {}
    lsp_progress[ev.data.client_id] = {
      name = client.name,
      title = value.title or prev.title or '',
      pct = value.percentage or prev.pct,
    }
  end
  refresh()
end

-- Servidores LSP ativos no buffer, pelo nome.
local lsp_names = cache(function(buf)
  local names = vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = buf }))
  return #names > 0 and ('󰘚 ' .. table.concat(names, ' ')) or ''
end)

-- LSP: mostra o progresso enquanto o servidor trabalha (ex.: indexando) e, fora isso, os nomes.
local function lsp_status()
  local _, p = next(lsp_progress)
  if not p then return lsp_names() end
  -- '%%' porque '%' é caractere de formatação na statusline
  local pct = p.pct and (' ' .. p.pct .. '%%') or ''
  if vim.o.columns < 180 or p.title == '' then
    return '󰐷 ' .. p.name .. pct -- compacto: 󰐷 intelephense 43%
  end
  local title = p.title:gsub('%%', '%%%%')
  if vim.fn.strchars(title) > 24 then title = vim.fn.strcharpart(title, 0, 23) .. '…' end
  return '󰐷 ' .. p.name .. ': ' .. title .. pct
end

-- Formatador que roda ao salvar (conform) e se está ligado (<leader>uf).
local formatter = cache(function(buf)
  local ok, conform = pcall(require, 'conform')
  if not ok then return '' end
  local names = {}
  for _, f in ipairs(conform.list_formatters_to_run(buf)) do
    if f.available ~= false then table.insert(names, f.name) end
  end
  return #names > 0 and table.concat(names, ' ') or ''
end)
local function formatter_status()
  local names = formatter()
  if names == '' then return '' end
  return '󰉼 ' .. (vim.g.disable_autoformat and 'off' or names)
end

-- Barra de progresso vertical no lugar do "42%".
local function scrollbar()
  local bars = { '▁', '▂', '▃', '▄', '▅', '▆', '▇', '█' }
  local line, total = vim.fn.line('.'), vim.fn.line('$')
  return bars[math.min(#bars, math.floor((line - 1) / math.max(total, 1) * #bars) + 1)]
end

-- Indentação: ␠4 (espaços) ou ⇥4 (tab).
local function indent()
  return (vim.bo.expandtab and '␠' or '⇥') .. vim.bo.shiftwidth
end

return {
  'nvim-lualine/lualine.nvim',
  lazy = false,
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function(_, opts)
    local group = vim.api.nvim_create_augroup('user_statusline', { clear = true })
    -- Atualiza na hora ao começar/parar de gravar macro.
    vim.api.nvim_create_autocmd({ 'RecordingEnter', 'RecordingLeave' }, { group = group, callback = refresh })
    vim.api.nvim_create_autocmd('LspProgress', { group = group, callback = on_lsp_progress })
    -- Servidor que cai no meio de uma indexação nunca manda o 'end'.
    vim.api.nvim_create_autocmd('LspDetach', {
      group = group,
      callback = function(ev)
        lsp_progress[ev.data.client_id] = nil
        refresh()
      end,
    })
    vim.api.nvim_create_autocmd({ 'BufEnter', 'FileType', 'LspAttach', 'LspDetach' }, {
      group = group,
      callback = function() for _, clear in ipairs(caches) do clear() end end,
    })
    require('lualine').setup(opts)
  end,
  opts = {
    options = {
      theme = 'auto', -- usa lualine/themes/orbita.lua (ou o do tema ativo)
      globalstatus = true,
      section_separators = { left = '\u{e0bc}', right = '\u{e0ba}' }, -- placas inclinadas
      component_separators = { left = '╱', right = '╱' },
      disabled_filetypes = { statusline = { 'dashboard' } },
    },
    sections = {
      lualine_a = { { 'mode', fmt = mode } },
      lualine_b = {
        { project, cond = wide(130) },
        { 'branch', icon = '\u{e0a0}', cond = wide(100) },
      },
      lualine_c = {
        {
          'filename',
          path = 1, -- relativo ao projeto
          symbols = { modified = '●', readonly = '󰌾', unnamed = '[sem nome]', newfile = '[novo]' },
        },
        {
          'diff',
          symbols = { added = '\u{f457} ', modified = '\u{f459} ', removed = '\u{f458} ' },
          source = function()
            local s = vim.b.gitsigns_status_dict
            return s and { added = s.added, modified = s.changed, removed = s.removed }
          end,
        },
        { 'diagnostics', sources = { 'nvim_diagnostic' } },
        '%=', -- daqui em diante, centralizado
        { recording, color = 'DiagnosticError' },
      },
      lualine_x = {
        {
          function() return require('lazy.status').updates() end,
          cond = function() return require('lazy.status').has_updates() end,
          color = 'DiagnosticWarn',
        },
        { formatter_status, cond = wide(140) },
        { lsp_status, cond = wide(120) },
      },
      lualine_y = {
        { 'filetype', icon_only = false, cond = wide(100) },
        indent,
        { 'encoding', cond = function() return vim.bo.fileencoding ~= '' and vim.bo.fileencoding ~= 'utf-8' end },
        { 'fileformat', cond = function() return vim.bo.fileformat ~= 'unix' end },
      },
      lualine_z = {
        'searchcount',
        'selectioncount',
        { 'location', fmt = function(s) return (s:gsub('%s+', '')) end },
        scrollbar,
      },
    },
    extensions = { 'neo-tree', 'lazy', 'fugitive', 'quickfix', 'oil', 'mason' },
  },
}
