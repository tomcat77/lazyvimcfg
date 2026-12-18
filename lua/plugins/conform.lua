-- Formatter configuration for LazyVim
return {
  "stevearc/conform.nvim",
  optional = true,
  opts = {
    formatters_by_ft = {
      sql = { "sqlfluff" },
    },
    formatters = {
      sqlfluff = {
        args = { "fix", "--dialect", "postgres", "--ignore", "parsing", "--FIX-EVEN-UNPARSABLE", "-" },
        require_cwd = false,
        exit_codes = { 0, 1 },
      },
    },
  },
}
