return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd   = "ConformInfo",
    opts  = {
      formatters_by_ft = {
        go              = { "gofumpt", "goimports" },
        javascript      = { "prettier" },
        typescript      = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json            = { "prettier" },
        jsonc           = { "prettier" },
        html            = { "prettier" },
        css             = { "prettier" },
        markdown        = { "prettier" },
        lua             = { "stylua" },
        swift           = { "swiftformat" },
      },
      format_on_save = { timeout_ms = 3000, lsp_fallback = true },
    },
  },
}
