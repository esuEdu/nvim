return {
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    version      = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          prompt_prefix  = "   ",
          selection_caret = " ",
          layout_config  = { horizontal = { width = 0.9, preview_width = 0.5 } },
          file_ignore_patterns = { "node_modules", ".git/", "dist/", ".DS_Store" },
          vimgrep_arguments = {
            "rg", "--color=never", "--no-heading", "--with-filename",
            "--line-number", "--column", "--smart-case", "--hidden",
          },
          mappings = {
            i = { ["<C-j>"] = "move_selection_next", ["<C-k>"] = "move_selection_previous", ["<Esc>"] = "close" },
          },
        },
      })
      telescope.load_extension("fzf")
      -- load projects extension if available (registered by project.nvim)
      pcall(telescope.load_extension, "projects")
    end,
  },

  {
    "ThePrimeagen/harpoon",
    branch       = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    lazy         = true,
  },
}
