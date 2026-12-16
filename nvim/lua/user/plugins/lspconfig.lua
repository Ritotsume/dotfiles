-- Language Server Protocol (atualizado)

return {
  'neovim/nvim-lspconfig',
  event = 'VeryLazy',
  dependencies = {
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'b0o/schemastore.nvim',
  },
  config = function()
    require('mason').setup({
      ui = { height = 0.8 },
    })

    require('mason-lspconfig').setup({
      ensure_installed = {
        'intelephense',
        'vtsls',
        'tailwindcss',
        'jsonls',
        'lua_ls',
      },
      automatic_enable = false,
    })

    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    -- PHP
    vim.lsp.enable('intelephense')
    vim.lsp.config('intelephense', {
      capabilities = capabilities,
    })

    -- Vue / JS / TS (usando vtsls)
    local vue_language_server_path = vim.fn.expand('$MASON/packages/vue-language-server/node_modules/@vue/language-server')
    local tsserver_filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' }

    local vue_plugin = {
      name = '@vue/typescript-plugin',
      location = vue_language_server_path,
      languages = { 'vue' },
      configNamespace = 'typescript',
    }

    vim.lsp.config('vtsls', {
      capabilities = capabilities,
      settings = {
        vtsls = {
          tsserver = {
            globalPlugins = { vue_plugin },
          },
        },
      },
      filetypes = tsserver_filetypes,
    })
    vim.lsp.enable('vtsls')

    -- Tailwind
    vim.lsp.enable('tailwindcss')
    vim.lsp.config('tailwindcss', { capabilities = capabilities })

    -- JSON
    vim.lsp.enable('jsonls')
    vim.lsp.config('jsonls', {
      capabilities = capabilities,
      settings = {
        json = {
          schemas = require('schemastore').json.schemas(),
          validate = { enable = true },
        },
      },
    })

    -- Lua
    vim.lsp.enable('lua_ls')
    vim.lsp.config('lua_ls', {
      capabilities = capabilities,
      on_init = function(client)
        if client.workspace_folders then
          local path = client.workspace_folders[1].name
          if path ~= vim.fn.stdpath('config') and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then
            return
          end
        end
        client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua or {}, {
          runtime = { version = 'LuaJIT' },
          workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
        })
      end,
      settings = { Lua = {} },
    })

    -- Keymaps LSP: só nos buffers com LSP ativo.
    --
    -- O Neovim 0.11+ já define grn (rename), gra (code action), grr (references),
    -- gri (implementation), grt (type definition), gO (symbols) e <C-s> (signature
    -- help, insert). Aqui só trocamos alguns pela UI do Telescope e mantemos gd/ga.
    -- Um `gr` próprio NÃO deve existir: ele faria todos os gr* esperarem o timeout.
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('user_lsp_keymaps', { clear = true }),
      callback = function(args)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
        end
        local tb = function(picker)
          return function() require('telescope.builtin')[picker]() end
        end

        map('n', 'gd', tb('lsp_definitions'), 'Ir para definição')
        map('n', 'gD', vim.lsp.buf.declaration, 'Ir para declaração')
        map('n', 'grr', tb('lsp_references'), 'Referências')
        map('n', 'gri', tb('lsp_implementations'), 'Implementações')
        map('n', 'grt', tb('lsp_type_definitions'), 'Definição do tipo')
        map('n', 'K', function() vim.lsp.buf.hover({ border = 'rounded' }) end, 'Hover')
        map({ 'n', 'x' }, 'ga', vim.lsp.buf.code_action, 'Code action')
        map('n', '<leader>rn', vim.lsp.buf.rename, 'Renomear símbolo')
      end,
    })
  end,
}