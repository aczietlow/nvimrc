-- nvim-tree: file explorer
-- https://github.com/nvim-tree/nvim-tree.lua

-- Disable netrw so nvim-tree can take over directory buffers (e.g. `nvim .`).
-- This runs when lazy.nvim imports the spec, before netrw would load.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

return {
  'nvim-tree/nvim-tree.lua',
  version = '*',
  lazy = false,
  dependencies = {
    { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
  },
  keys = {
    { '<leader>pv', '<cmd>NvimTreeFindFileToggle<CR>', desc = 'Toggle project file tree' },
  },
  opts = {
    on_attach = function(bufnr)
      local api = require 'nvim-tree.api'
      api.config.mappings.default_on_attach(bufnr)

      -- netrw-style preview: show the file in the main pane, keep focus in the tree.
      -- (`p` stays as the default paste; <Tab> also previews.)
      vim.keymap.set('n', 'gP', api.node.open.preview, {
        buffer = bufnr,
        noremap = true,
        silent = true,
        nowait = true,
        desc = 'nvim-tree: Open Preview',
      })
    end,
    actions = {
      open_file = {
        -- Close the tree after opening a file with <CR> (preview keeps it open)
        quit_on_open = true,
      },
    },
    view = {
      width = 35,
    },
    renderer = {
      group_empty = true,
      icons = {
        show = {
          file = vim.g.have_nerd_font,
          folder = vim.g.have_nerd_font,
          folder_arrow = true,
          git = true,
        },
        glyphs = vim.g.have_nerd_font and {} or {
          folder = { arrow_closed = '>', arrow_open = 'v' },
          git = {
            unstaged = 'M',
            staged = 'S',
            unmerged = 'U',
            renamed = 'R',
            untracked = '?',
            deleted = 'D',
            ignored = 'I',
          },
        },
      },
    },
    update_focused_file = {
      enable = true,
    },
    filters = {
      dotfiles = false,
    },
  },
}
