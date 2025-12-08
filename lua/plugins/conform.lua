return {
  -- Disable rubocop auto-formatting for Ruby files
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      -- Remove rubocop from Ruby formatters
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.ruby = {}

      -- Also disable rubocop globally
      opts.formatters = opts.formatters or {}
      opts.formatters.rubocop = nil
    end,
  },
}