return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    {
      '<leader>cf',
      function() require('conform').format({ async = true }) end,
      mode = { 'n', 'x' },
      desc = 'Formatar arquivo/seleção',
    },
  },
  opts = {
    formatters_by_ft = {
      php = { "pint" },
      javascript = { "eslint_d", stop_after_first = true },
      typescript = { "eslint_d", stop_after_first = true },
      typescriptreact = { "eslint_d", stop_after_first = true },
    },
    -- Função em vez de tabela para permitir desligar com <leader>uf
    -- (receita "toggle format-on-save" do conform).
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return { timeout_ms = 1000 }
    end,
  },
}
