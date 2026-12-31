-- Claude Code dentro do Neovim (coder/claudecode.nvim).
-- Usa o mesmo protocolo das extensões oficiais de VS Code e JetBrains: o Claude
-- vê o arquivo e a seleção atuais e propõe edições como diff, que você aceita
-- (<leader>ia) ou recusa (<leader>id) antes de irem para o arquivo.
-- Atalhos em <leader>i ("IA"): o <leader>a já é do projectionist (classe ↔ teste).
-- Segredos fora do projeto (ex.: ~/intelephense/licence.txt): bloqueie no
-- ~/.claude/settings.json com permissions.deny = { "Read(~/intelephense/**)" }.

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
