-- Claude Code dentro do Neovim (coder/claudecode.nvim).
-- Usa o mesmo protocolo das extensões oficiais de VS Code e JetBrains: o Claude
-- vê o arquivo e a seleção atuais e propõe edições como diff, que você aceita
-- (<leader>ia) ou recusa (<leader>id) antes de irem para o arquivo.
-- Atalhos em <leader>i ("IA"): o <leader>a já é do projectionist (classe ↔ teste).
-- Segredos fora do projeto (ex.: ~/intelephense/licence.txt): bloqueie no
-- ~/.claude/settings.json com permissions.deny = { "Read(~/intelephense/**)" }.

-- Arquivos do user/secrets.lua: o texto selecionado não vai para o Claude e eles não podem
-- ser adicionados ao contexto. O plugin não tem opção para isso, daí envolver as funções dele.
local function block_secrets()
  local is_secret = require('user.secrets').is_secret

  local function guard(module, name, blocked)
    local original = assert(module[name], 'claudecode.nvim mudou: ' .. name .. ' não existe, segredos sem bloqueio')
    module[name] = function(...)
      if blocked(...) then return nil, 'arquivo com segredos: não enviado ao Claude' end
      return original(...)
    end
  end

  local selection = require('claudecode.selection')
  local current_is_secret = function() return is_secret(vim.api.nvim_buf_get_name(0)) end
  for _, name in ipairs({ 'get_visual_selection', 'get_visual_selection_from_marks', 'get_range_selection' }) do
    guard(selection, name, current_is_secret)
  end

  local claudecode = require('claudecode')
  for _, name in ipairs({ 'send_at_mention', '_broadcast_at_mention' }) do
    guard(claudecode, name, is_secret)
  end
end

return {
  'coder/claudecode.nvim',
  -- Sem snacks.nvim: usa o terminal nativo do Neovim.
  opts = {
    terminal = {
      provider = 'native',
      split_side = 'right',
      split_width_percentage = 0.35,
    },
  },
  config = function(_, opts)
    block_secrets()
    require('claudecode').setup(opts)
  end,
  cmd = {
    'ClaudeCode', 'ClaudeCodeFocus', 'ClaudeCodeSelectModel', 'ClaudeCodeAdd', 'ClaudeCodeSend',
    'ClaudeCodeTreeAdd', 'ClaudeCodeStatus', 'ClaudeCodeStart', 'ClaudeCodeStop', 'ClaudeCodeOpen',
    'ClaudeCodeClose', 'ClaudeCodeDiffAccept', 'ClaudeCodeDiffDeny', 'ClaudeCodeCloseAllDiffs',
  },
  keys = {
    { '<leader>ic', '<cmd>ClaudeCode<cr>', desc = 'Abrir/fechar Claude' },
    { '<leader>if', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focar Claude' },
    { '<leader>ir', '<cmd>ClaudeCode --resume<cr>', desc = 'Retomar sessão' },
    { '<leader>iC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continuar última sessão' },
    { '<leader>im', '<cmd>ClaudeCodeSelectModel<cr>', desc = 'Escolher modelo' },
    { '<leader>ib', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Adicionar buffer ao contexto' },
    { '<leader>is', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Enviar seleção' },
    { '<leader>is', '<cmd>ClaudeCodeTreeAdd<cr>', ft = { 'neo-tree', 'oil' }, desc = 'Adicionar arquivo ao contexto' },
    { '<leader>ia', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Aceitar diff' },
    { '<leader>id', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Recusar diff' },
  },
}
