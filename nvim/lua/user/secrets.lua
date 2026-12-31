-- Arquivos com segredos: fora do Copilot, do claudecode.nvim, do preview do Telescope e do <leader>G.
-- São globs aplicados só ao nome do arquivo, em qualquer pasta.

local M = {}

M.patterns = {
  -- Variáveis de ambiente: .env, .env.local.php (Symfony), .envrc, abc.env, abc.env.local
  '.env*', '*.env', '*.env.*',
  -- Tokens de gerenciadores de pacotes, git e serviços
  'auth.json', '.npmrc', '.yarnrc.yml', '.git-credentials', '.github-secret', '.netrc', '.sentryclirc',
  -- Chave privada do cofre do Symfony (config/secrets/)
  '*.decrypt.private.php',
  -- Chaves privadas e certificados (JWT, OAuth do Passport, SSH)
  '*.pem', '*.key', '*.p8', '*.p12', '*.pfx', '*.ppk', 'id_rsa', 'id_dsa', 'id_ecdsa', 'id_ed25519',
  -- Assinatura do app Android (React Native)
  '*.jks', '*.keystore', 'keystore.properties',
  -- Nuvem, infraestrutura e banco
  'credentials.json', 'service-account*.json', 'secrets.json', 'secrets.yml', 'secrets.yaml',
  '*.tfvars', '*.tfstate', '.pgpass', '.my.cnf', '.htpasswd',
}

local matchers = vim.tbl_map(vim.glob.to_lpeg, M.patterns)

function M.is_secret(path)
  local name = vim.fs.basename(path)
  return vim.iter(matchers):any(function(matcher) return matcher:match(name) ~= nil end)
end

-- Argumentos para o rg pular esses arquivos.
function M.rg_excludes()
  return vim.tbl_map(function(pattern) return '--glob=!' .. pattern end, M.patterns)
end

return M
