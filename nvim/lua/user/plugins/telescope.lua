-- Fuzzy finder

-- O rg não tem exceção ao .gitignore: a segunda busca acrescenta os .env, e o awk tira os repetidos.
local find_files_with_env = {
  'sh', '-c', [[{
    rg --files --hidden --color never
    rg --files --hidden --no-ignore --color never -g '.env' -g '.env.*' -g '!{.git,node_modules,vendor}'
  } | awk '!seen[$0]++']],
}

-- Não mostra segredos no preview; os modelos sem valores reais continuam visíveis.
local env_templates = { ['.env.example'] = true, ['.env.dist'] = true }
local function hide_secrets_preview(filepath, bufnr, opts)
  local name = vim.fs.basename(filepath)
  local is_env = (name == '.env' or vim.startswith(name, '.env.')) and not env_templates[name]
  if not (is_env or name == 'auth.json' or vim.endswith(name, '.pem')) then return true end

  require('telescope.previewers.utils').set_preview_message(bufnr, opts.winid, 'Preview desativado: arquivo com segredos', ' ')
  return false
end

return {
  'nvim-telescope/telescope.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'nvim-telescope/telescope-live-grep-args.nvim',
    'nvim-telescope/telescope-ui-select.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release' },
  },
  keys = {
    { '<leader>f', function() require('telescope.builtin').find_files({ find_command = find_files_with_env }) end, desc = 'Buscar arquivo' },
    { '<leader>F', function() require('telescope.builtin').find_files({ no_ignore = true, prompt_title = 'All Files' }) end, desc = 'Buscar arquivo (inclui ignorados)' },
    { '<leader>b', function() require('telescope.builtin').buffers() end, desc = 'Buffers abertos' },
    { '<leader>g', function() require('telescope').extensions.live_grep_args.live_grep_args({
      prompt_title = 'Grep Project',
      vimgrep_arguments = {
        "rg",
        "--hidden",
        "-L",
        "--color=never",
        "--sort=path",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
      }
    }) end, desc = 'Grep no projeto' },
    { '<leader>G', function() require('telescope').extensions.live_grep_args.live_grep_args({
      prompt_title = 'Grep All Files',
      vimgrep_arguments = {
        "rg",
        "--hidden",
        "--no-ignore",
        "--glob=!.env", -- segredos não aparecem nos resultados
        "--glob=!.env.*",
        "--glob=!auth.json",
        "--glob=!*.pem",
        "-L",
        "--color=never",
        "--sort=path",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
      },
    }) end, desc = 'Grep (inclui ignorados)' },
    -- <leader>s = [s]earch
    { '<leader>ss', function() require('telescope.builtin').lsp_document_symbols() end, desc = 'Símbolos do arquivo' },
    { '<leader>sS', function() require('telescope.builtin').lsp_dynamic_workspace_symbols() end, desc = 'Símbolos do projeto (classes, métodos)' },
    { '<leader>sw', function() require('telescope.builtin').grep_string() end, mode = { 'n', 'x' }, desc = 'Grep da palavra/seleção' },
    { '<leader>s/', function() require('telescope.builtin').current_buffer_fuzzy_find() end, desc = 'Buscar no buffer' },
    { '<leader>sr', function() require('telescope.builtin').resume() end, desc = 'Retomar última busca' },
    { '<leader>so', function() require('telescope.builtin').oldfiles({ only_cwd = true }) end, desc = 'Arquivos recentes (projeto)' },
    { '<leader>sd', function() require('telescope.builtin').diagnostics() end, desc = 'Diagnósticos do projeto' },
    { '<leader>sh', function() require('telescope.builtin').help_tags() end, desc = 'Help' },
    { '<leader>sk', function() require('telescope.builtin').keymaps() end, desc = 'Atalhos' },
    { '<leader>sc', function() require('telescope.builtin').commands() end, desc = 'Comandos' },
    { '<leader>sq', function() require('telescope.builtin').quickfix() end, desc = 'Quickfix' },
    { '<leader>hs', function() require('telescope.builtin').git_status() end, desc = 'Arquivos alterados (git status)' },
    { '<leader>hl', function() require('telescope.builtin').git_bcommits() end, desc = 'Commits do arquivo' },
    { 'z=', function() require('telescope.builtin').spell_suggest() end, desc = 'Sugestões de ortografia' },
  },
  config = function ()
    local actions = require('telescope.actions')

    require('telescope').setup({
      defaults = {
        path_display = { truncate = 1 },
        prompt_prefix = '   ',
        selection_caret = '  ',
        layout_config = {
          prompt_position = 'top',
        },
        preview = {
          filesize_limit = 1,
          timeout = 200,
          msg_bg_fillchar = ' ',
          filetype_hook = hide_secrets_preview,
        },
        sorting_strategy = 'ascending',
        mappings = {
          i = {
            ['<esc>'] = actions.close,
            ['<C-Down>'] = actions.cycle_history_next,
            ['<C-Up>'] = actions.cycle_history_prev,
          },
        },
        file_ignore_patterns = { '.git/' },
      },
      extensions = {
        live_grep_args = {
          mappings = {
            i = {
              ["<C-k>"] = require("telescope-live-grep-args.actions").quote_prompt(),
              ["<C-space>"] = actions.to_fuzzy_refine,
            },
          },
        },
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },
      },
      pickers = {
        find_files = {
          hidden = true,
        },
        buffers = {
          previewer = false,
          layout_config = {
            width = 80,
          },
        },
        oldfiles = {
          prompt_title = 'History',
        },
        lsp_references = {
          previewer = false,
        },
        lsp_definitions = {
          previewer = false,
        },
        lsp_document_symbols = {
          symbol_width = 55,
        },
      },
    })

    require('telescope').load_extension('fzf')
    require('telescope').load_extension('ui-select')
  end,
}
