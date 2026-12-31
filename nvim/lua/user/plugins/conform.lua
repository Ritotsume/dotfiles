local function php_cs_fixer_root(ctx)
  return vim.fs.root(ctx.dirname, { '.php-cs-fixer.php', '.php-cs-fixer.dist.php' })
end

-- Com vim.g.php_docker definido, roda o formatador no container (veja user/php_docker.lua).
local function in_docker(formatter, cmd)
  local php_docker = require('user.php_docker')
  local args = php_docker.exec_args(vim.list_extend(cmd, { '$RELATIVE_FILEPATH' }))
  if not args then return formatter end

  return vim.tbl_extend('force', formatter, {
    command = 'docker',
    args = args,
    cwd = function(_, ctx) return php_docker.root(ctx.dirname) end,
    require_cwd = true,
  })
end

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
      php = { "pint", "php_cs_fixer", stop_after_first = true },
      javascript = { "eslint_d", stop_after_first = true },
      javascriptreact = { "eslint_d", stop_after_first = true },
      typescript = { "eslint_d", stop_after_first = true },
      typescriptreact = { "eslint_d", stop_after_first = true },
    },
    formatters = {
      -- Um pint global não passa na frente do php-cs-fixer em projetos que usam só este.
      pint = function()
        return in_docker({
          condition = function(_, ctx)
            if vim.fs.root(ctx.dirname, { 'vendor/bin/pint', 'pint.json' }) then return true end
            return not vim.g.php_docker and not php_cs_fixer_root(ctx)
          end,
        }, { 'vendor/bin/pint' })
      end,
      -- Só em projetos com config própria: sem ela, o php-cs-fixer aplicaria regras genéricas.
      php_cs_fixer = function()
        return in_docker({
          condition = function(_, ctx) return php_cs_fixer_root(ctx) ~= nil end,
          cwd = function(_, ctx) return php_cs_fixer_root(ctx) end,
        }, { 'vendor/bin/php-cs-fixer', 'fix' })
      end,
    },
    -- Função em vez de tabela para permitir desligar com <leader>uf
    -- (receita "toggle format-on-save" do conform).
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      -- O php-cs-fixer leva mais tempo para iniciar que o eslint_d.
      return { timeout_ms = vim.bo[bufnr].filetype == 'php' and 3000 or 1000 }
    end,
  },
}
