return {
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    ft   = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    opts = {
      settings = {
        expose_as_code_action   = "all",
        complete_function_calls = true,
        jsx_close_tag = {
          enable    = true,
          filetypes = { "javascriptreact", "typescriptreact" },
        },
        tsserver_file_preferences = {
          includeInlayParameterNameHints         = "none",
          includeInlayFunctionParameterTypeHints = false,
          includeInlayReturnTypeHints            = false,
        },
      },
    },
  },

  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    ft           = "json",
    config = function()
      require("package-info").setup({ colors = { up_to_date = "#6d6d6d", outdated = "#ffca85" } })
      local pi  = require("package-info")
      local map = vim.keymap.set
      map("n", "<leader>ns", pi.show,    { desc = "NPM: versions" })
      map("n", "<leader>nu", pi.update,  { desc = "NPM: update" })
      map("n", "<leader>nd", pi.delete,  { desc = "NPM: delete" })
      map("n", "<leader>ni", pi.install, { desc = "NPM: install" })
    end,
  },
}
