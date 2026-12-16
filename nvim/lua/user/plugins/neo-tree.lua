-- File tree sidebar

return {
  'nvim-neo-tree/neo-tree.nvim',
  cmd = 'Neotree',
  keys = {
    { '<leader>n', ':Neotree reveal toggle<CR>', desc = 'Árvore de arquivos' },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
    "MunifTanjim/nui.nvim",
    {
      's1n7ax/nvim-window-picker',
      -- Cores vindas da paleta do tema, para acompanhar mudanças no orbita.
      opts = function()
        local c = require('orbita').colors()
        return {
          filter_rules = {
            autoselect_one = true,
            include_current_win = false,
            bo = {
              filetype = { 'neo-tree', "neo-tree-popup", "notify" },
              buftype = { 'terminal', "quickfix" },
            },
          },
          highlights = {
            statusline = {
              focused = { fg = c.bg_deep, bg = c.cyan, bold = true },
              unfocused = { fg = c.bg_deep, bg = c.teal, bold = true },
            },
          },
        }
      end,
    },
  },
  opts = {
    close_if_last_window = true,
    hide_root_node = true,
    sources = {
      "filesystem",
      "buffers",
      "git_status",
      "document_symbols",
    },
    -- Abas no topo da árvore. Troque com < e > (ou clique).
    -- Cores: grupos NeoTreeTab* (definidos pelo tema orbita).
    source_selector = {
      winbar = true,
      statusline = false,
      sources = {
        { source = 'filesystem', display_name = '󰉋 Files' },
        { source = 'buffers', display_name = '󰓩 Buffers' },
        { source = 'git_status', display_name = '\u{e702} Git' },
      },
      tabs_layout = 'active',   -- a aba ativa ganha o espaço; as outras encolhem
      content_layout = 'center',
      padding = 1,
      separator = { left = '\u{e0ba}', right = '\u{e0bc}' }, -- placas inclinadas, como na statusline
      show_separator_on_edge = true,
      highlight_background = 'NeoTreeTabBackground',
    },
    event_handlers = {
      {
        event = "file_opened",
        handler = function (file_path)
          require("neo-tree.command").execute({ action = "close" })
        end,
      }
    },
    default_component_configs = {
      indent = {
        padding = 0,
      },
      name = {
        use_git_status_colors = false,
        highlight_opened_files = true,
      },
    },
    window = {
      mappings = {
        ["<cr>"] = "open_with_window_picker",
      },
    },
    filesystem = {
      filtered_items = {
        hide_dotfiles = false,
        hide_by_name = {
          ".git",
        },
      },
      -- follow_current_file = {
      --   enabled = true,
      -- },
      group_empty_dirs = false
    },
  },
}
