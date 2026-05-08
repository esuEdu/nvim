return {
  {
    "ray-x/go.nvim",
    dependencies = { "ray-x/guihua.lua", "nvim-treesitter/nvim-treesitter" },
    ft    = { "go", "gomod", "gowork" },
    build = ':lua require("go.install").update_all_sync()',
    config = function()
      require("go").setup({
        goimports     = "gopls",
        gofmt         = "gofumpt",
        max_line_len  = 120,
        lsp_cfg       = false,
        lsp_on_attach = false,
        lsp_gofumpt   = true,
        dap_debug     = true,
      })
      local map = vim.keymap.set
      map("n", "<leader>gr",  "<cmd>GoRun<cr>",        { desc = "Go: run" })
      map("n", "<leader>gt",  "<cmd>GoTest<cr>",       { desc = "Go: test" })
      map("n", "<leader>gtf", "<cmd>GoTestFunc<cr>",   { desc = "Go: test func" })
      map("n", "<leader>ga",  "<cmd>GoAlt<cr>",        { desc = "Go: alt file" })
      map("n", "<leader>ge",  "<cmd>GoIfErr<cr>",      { desc = "Go: if err" })
      map("n", "<leader>gfs", "<cmd>GoFillStruct<cr>", { desc = "Go: fill struct" })
    end,
  },
}
