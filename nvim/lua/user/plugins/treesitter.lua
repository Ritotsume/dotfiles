-- Syntax highlighting
--
-- Usa o branch `main` do nvim-treesitter (o `master` está congelado e não
-- suporta Neovim 0.12). Requer `tree-sitter-cli` >= 0.26.1, `tar`, `curl` e
-- um compilador C no PATH.

local parsers = {
  'arduino',
  'bash',
  'blade',
  'comment',
  'css',
  'diff',
  'dockerfile',
  'git_config',
  'git_rebase',
  'gitattributes',
  'gitcommit',
  'gitignore',
  'go',
  'html',
  'http',
  'ini',
  'javascript',
  'json', -- também atende o filetype jsonc (o parser jsonc foi removido)
  'lua',
  'make',
  'markdown',
  'markdown_inline', -- usado pelo hover (K) do LSP
  'passwd',
  'php',
  'php_only',
  'phpdoc',
  'python',
  'regex',
  'ruby',
  'rust',
  'sql',
  'svelte',
  'tsx',
  'twig',
  'typescript',
  'vim',
  'vimdoc',
  'vue',
  'xml',
  'yaml',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false, -- o branch main não suporta lazy-loading
    build = ':TSUpdate',
    config = function()
      vim.filetype.add({
        pattern = {
          ['.*%.blade%.php'] = 'blade',
        },
      })

      require('nvim-treesitter').install(parsers)

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
        callback = function(args)
          -- Highlight (só inicia se houver parser para o filetype)
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end

          -- Folds via treesitter
          vim.wo[0][0].foldmethod = 'expr'
          vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'

          -- Indentação (experimental no branch main); yaml fica de fora
          if vim.bo[args.buf].filetype ~= 'yaml' then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    event = 'VeryLazy',
    config = function()
      require('nvim-treesitter-textobjects').setup({
        select = { lookahead = true },
      })

      local select = function(query)
        return function()
          require('nvim-treesitter-textobjects.select').select_textobject(query, 'textobjects')
        end
      end

      vim.keymap.set({ 'x', 'o' }, 'if', select('@function.inner'))
      vim.keymap.set({ 'x', 'o' }, 'af', select('@function.outer'))
      vim.keymap.set({ 'x', 'o' }, 'ia', select('@parameter.inner'))
      vim.keymap.set({ 'x', 'o' }, 'aa', select('@parameter.outer'))
      vim.keymap.set({ 'x', 'o' }, 'ic', select('@class.inner'))
      vim.keymap.set({ 'x', 'o' }, 'ac', select('@class.outer'))

      -- ]m / [m: próximo / anterior início de função ou método
      local move = require('nvim-treesitter-textobjects.move')
      vim.keymap.set({ 'n', 'x', 'o' }, ']m', function() move.goto_next_start('@function.outer', 'textobjects') end,
        { desc = 'Próxima função' })
      vim.keymap.set({ 'n', 'x', 'o' }, '[m', function() move.goto_previous_start('@function.outer', 'textobjects') end,
        { desc = 'Função anterior' })
    end,
  },

  {
    'JoosepAlviste/nvim-ts-context-commentstring',
    event = 'VeryLazy',
    opts = {
      languages = {
        php_only = '// %s',
        php = '// %s',
      },
      custom_calculation = function(_, language_tree)
        if vim.bo.filetype == 'blade' then
          if language_tree:lang() == 'html' then
            return '{{-- %s --}}'
          end
          return '// %s'
        end
      end,
    },
  },
}
