return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    -- Recommended for `ask()` and `select()`.
    -- Required for `snacks` provider.
    ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
    { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },

    -- Cursor-like diff visualization
    {
      "lewis6991/gitsigns.nvim",
      opts = {
        signcolumn = true,
        numhl = true,
        linehl = false,
        current_line_blame = true,
        current_line_blame_opts = {
          delay = 100,
        },
      },
    },

    -- Enhanced UI for better visual feedback
    {
      "folke/noice.nvim",
      opts = {
        lsp = {
          progress = {
            enabled = true,
          },
          hover = {
            enabled = true,
          },
          signature = {
            enabled = true,
          },
        },
      },
    },
  },
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {
      -- Enhanced for vibe coding
      auto_save = true,
      auto_load = true,
      events = {
        reload = true,
        save = true,
      },
      ui = {
        float = {
          border = "rounded",
          title = " opencode ",
        },
      },
      -- Cursor-like behavior
      inline_diffs = true,
      highlight_changes = true,
    }

    -- Required for `opts.events.reload`.
    vim.o.autoread = true

    -- Opencode keymaps: <leader>o + single letter (3 keypresses max)
    -- Core commands
    vim.keymap.set({ "n", "x" }, "<leader>oa", function()
      require("opencode").ask("@this: ", { submit = true })
    end, { desc = "Ask opencode" })

    vim.keymap.set({ "n", "x" }, "<leader>ox", function()
      require("opencode").select()
    end, { desc = "Execute opencode action…" })

    vim.keymap.set({ "n", "x" }, "<leader>op", function()
      require("opencode").prompt("@this")
    end, { desc = "Add to opencode" })

    vim.keymap.set({ "n", "t" }, "<leader>ot", function()
      require("opencode").toggle()
    end, { desc = "Toggle opencode" })

    -- Session management
    vim.keymap.set("n", "<leader>ol", function()
      require("opencode").command("session.list")
    end, { desc = "List sessions" })

    vim.keymap.set("n", "<leader>on", function()
      require("opencode").command("session.new")
    end, { desc = "Start new session" })

    vim.keymap.set("n", "<leader>os", function()
      require("opencode").command("session.share")
    end, { desc = "Share current session" })

    vim.keymap.set("n", "<leader>oi", function()
      require("opencode").command("session.interrupt")
    end, { desc = "Interrupt current session" })

    vim.keymap.set("n", "<leader>oc", function()
      require("opencode").command("session.compact")
    end, { desc = "Compact current session" })

    -- Navigation
    vim.keymap.set("n", "<leader>oh", function()
      require("opencode").command("session.half.page.up")
    end, { desc = "Half page up" })

    vim.keymap.set("n", "<leader>od", function()
      require("opencode").command("session.half.page.down")
    end, { desc = "Half page down" })

    vim.keymap.set("n", "<leader>oU", function()
      require("opencode").command("session.page.up")
    end, { desc = "Page up" })

    vim.keymap.set("n", "<leader>oD", function()
      require("opencode").command("session.page.down")
    end, { desc = "Page down" })

    vim.keymap.set("n", "<leader>of", function()
      require("opencode").command("session.first")
    end, { desc = "Jump to first message" })

    vim.keymap.set("n", "<leader>oL", function()
      require("opencode").command("session.last")
    end, { desc = "Jump to last message" })

    -- Actions
    vim.keymap.set("n", "<leader>ou", function()
      require("opencode").command("session.undo")
    end, { desc = "Undo last action" })

    vim.keymap.set("n", "<leader>or", function()
      require("opencode").command("session.redo")
    end, { desc = "Redo last undone action" })

    vim.keymap.set("n", "<leader>oS", function()
      require("opencode").command("prompt.submit")
    end, { desc = "Submit TUI input" })

    vim.keymap.set("n", "<leader>oC", function()
      require("opencode").command("prompt.clear")
    end, { desc = "Clear TUI input" })

    vim.keymap.set("n", "<leader>oA", function()
      require("opencode").command("agent.cycle")
    end, { desc = "Cycle agent" })

    -- You may want these if you stick with the opinionated "<C-a>" and "<C-x>" above — otherwise consider "<leader>o".
    -- vim.keymap.set("n", "+", "<C-a>", { desc = "Increment", noremap = true })
    -- vim.keymap.set("n", "-", "<C-x>", { desc = "Decrement", noremap = true })
  end,
}
