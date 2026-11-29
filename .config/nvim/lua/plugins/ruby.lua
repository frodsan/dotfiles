-- Turn off the global rubocop from Mason. ruby-lsp runs the project's own
-- rubocop from its Gemfile for diagnostics and formatting.
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers.rubocop = { enabled = false }
    end,
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft.ruby = nil
    end,
  },
}
