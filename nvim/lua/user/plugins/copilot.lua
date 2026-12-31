-- GitHub Copilot

-- O conteúdo de arquivos com segredos não pode chegar ao servidor do Copilot.
local function block_secrets()
  vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('user_copilot_secrets', { clear = true }),
    pattern = { '.env', '.env.*', 'auth.json', '*.pem' },
    callback = function(args) vim.b[args.buf].copilot_disabled = true end,
  })

  -- Ao iniciar, o vim.lsp.start anexa o buffer atual sem olhar o copilot_disabled:
  -- sem isto, `nvim .env` enviaria o arquivo.
  local lsp_start = vim.lsp.start
  vim.lsp.start = function(config, opts)
    if config.name == 'GitHub Copilot' and vim.b.copilot_disabled then
      opts = vim.tbl_extend('force', opts or {}, { attach = false })
    end
    return lsp_start(config, opts)
  end
end

return {
  'github/copilot.vim',
  config = function()
    block_secrets()

    vim.cmd([[
      imap <silent><script><expr> <M-CR> copilot#Accept("\<CR>")
      let g:copilot_no_tab_map = v:true
    ]])
  end,
}
