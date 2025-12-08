return {
  -- disabled, giving too manny colorized lines
  -- Enhanced diff visualization (Cursor-like)
  -- {
  --   "lewis6991/gitsigns.nvim",
  --   event = "VeryLazy",
  --   opts = {
  --     signcolumn = true,
  --     numhl = true,
  --     linehl = false,
  --     word_diff = true,
  --     current_line_blame = true,
  --     current_line_blame_opts = {
  --       delay = 100,
  --     },
  --     signs = {
  --       add = { text = "▎" },
  --       change = { text = "▎" },
  --       delete = { text = "" },
  --       topdelete = { text = "" },
  --       changedelete = { text = "▎" },
  --     },
  --   },
  -- },
  -- Better visual feedback
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      lsp = {
        progress = { enabled = true },
        hover = { enabled = true },
        signature = { enabled = true },
        message = { enabled = true },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
      },
    },
  },

  -- Inline hints and documentation
  {
    "folke/trouble.nvim",
    opts = { focus = true },
    cmd = "Trouble",
  },

  -- Enhanced UI elements
  {
    "stevearc/dressing.nvim",
    opts = {},
  },

  -- Lualine with opencode status
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_z, {
        require("opencode").statusline,
      })
    end,
  },

  -- Disable latex in render-markdown
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      latex = { enabled = false },
    },
  },
}
