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

    -- Keymaps LSP (podem ser simplificados depois)
    -- Keymaps LSP (versão mais robusta)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = 'Go to references' })
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, { desc = 'Go to implementation' })
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Hover' })
    vim.keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, { desc = 'Rename' })
    vim.keymap.set('n', 'ga', vim.lsp.buf.code_action, { desc = 'Code action' })
    vim.keymap.set('n', '<Leader>d', vim.diagnostic.open_float, { desc = 'Diagnostics' })
  end,
}