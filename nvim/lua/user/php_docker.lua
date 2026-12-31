-- PHP dentro do Docker, para o conform (pint, php-cs-fixer) e o nvim-lint (phpstan).
-- Cada projeto define no .nvim.lua da raiz (veja o README):
--   vim.g.php_docker = { service = 'php', workdir = '/app' }  -- workdir é opcional
-- Os caminhos vão relativos à raiz do projeto, que precisa estar montada no container.

local M = {}

-- Argumentos do `docker` para rodar `cmd` no container, ou nil se o projeto não usa Docker.
function M.exec_args(cmd)
  local docker = vim.g.php_docker
  if not docker then return nil end

  local args = { 'compose', 'exec', '-T' }
  if docker.workdir then vim.list_extend(args, { '-w', docker.workdir }) end
  table.insert(args, docker.service)
  return vim.list_extend(args, cmd)
end

-- Raiz do projeto PHP que contém o arquivo ou pasta.
function M.root(path)
  return vim.fs.root(path, 'composer.json')
end

return M
