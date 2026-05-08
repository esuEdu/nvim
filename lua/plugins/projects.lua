return {
  {
    "ahmedkhalf/project.nvim",
    event = "VeryLazy",
    config = function()
      require("project_nvim").setup({
        detection_methods = { "pattern", "lsp" },
        patterns = { ".git", "go.mod", "package.json", "Makefile", "*.xcodeproj", "*.xcworkspace" },
        show_hidden = false,
        silent_chdir = true,
      })
      -- Telescope extension is loaded inside telescope.lua config via pcall
    end,
  },
}
