return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile", "VeryLazy" },
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    config = function()
      -- Guard: plugin may not be installed on first boot
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if not ok then return end

      configs.setup({
        ensure_installed = {
          "lua", "luadoc",
          "go", "gomod", "gowork", "gosum",
          "javascript", "typescript", "tsx", "json", "jsonc",
          "swift", "html", "css",
          "markdown", "markdown_inline", "bash", "yaml", "toml",
          "vim", "vimdoc", "query",
        },
        auto_install = true,
        highlight    = { enable = true },
        indent       = { enable = true },
        textobjects = {
          select = {
            enable    = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer", ["if"] = "@function.inner",
              ["ac"] = "@class.outer",    ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",["ia"] = "@parameter.inner",
            },
          },
          move = {
            enable              = true,
            goto_next_start     = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
            goto_next_end       = { ["]F"] = "@function.outer", ["]C"] = "@class.outer" },
            goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
            goto_previous_end   = { ["[F"] = "@function.outer", ["[C"] = "@class.outer" },
          },
        },
      })
    end,
  },
}
