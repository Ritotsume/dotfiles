-- Com vim.g.php_docker definido, roda o phpstan no container (veja user/php_docker.lua).
local function phpstan()
  local linter = require('lint.linters.phpstan')
  local php_docker = require('user.php_docker')
  local file = vim.api.nvim_buf_get_name(0)
  local root = php_docker.root(file)
  local relative = root and vim.fs.relpath(root, file)
  local cmd = vim.list_extend({ 'vendor/bin/phpstan' }, linter.args)
  local args = relative and php_docker.exec_args(vim.list_extend(cmd, { relative }))
  if not args then return linter end

  return vim.tbl_extend('force', linter, {
    cmd = 'docker',
    args = args,
    append_fname = false,
    cwd = root,
    parser = function(output, ...)
      -- O phpstan devolve o caminho do container; o parser original espera o do buffer.
      local result = vim.json.decode(output)
      for path, value in pairs(result.files) do
        if vim.endswith(path, '/' .. relative) then
          result.files = { [file] = value }
          break
        end
      end
      return linter.parser(vim.json.encode(result), ...)
    end,
  })
end

return {
  'mfussenegger/nvim-lint',
  config = function()
    require('lint').linters_by_ft = {
      javascript = { 'eslint_d' },
      javascriptreact = { 'eslint_d' },
      typescript = { 'eslint_d' },
      typescriptreact = { 'eslint_d' },
      php = { 'phpstan' },
    }

    require('lint').linters.phpstan = phpstan

    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}
