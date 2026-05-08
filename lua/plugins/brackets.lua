return {
  -- Colorize matching bracket pairs by nesting level
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "BufReadPost",
    config = function()
      local rd = require("rainbow-delimiters")
      require("rainbow-delimiters.setup").setup({
        strategy = { [""] = rd.strategy["global"] },
        query    = { [""] = "rainbow-delimiters", lua = "rainbow-blocks" },
        -- Dracula palette: purple → cyan → green → yellow → pink → blue → orange
        highlight = {
          "RainbowDelimiterPurple",
          "RainbowDelimiterCyan",
          "RainbowDelimiterGreen",
          "RainbowDelimiterYellow",
          "RainbowDelimiterPink",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
        },
      })

      -- Define highlight groups using Dracula colors
      vim.api.nvim_set_hl(0, "RainbowDelimiterPurple", { fg = "#c792ea" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterCyan",   { fg = "#8be9fd" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterGreen",  { fg = "#50fa7b" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", { fg = "#f1fa8c" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterPink",   { fg = "#ff79c6" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterBlue",   { fg = "#82aaff" })
      vim.api.nvim_set_hl(0, "RainbowDelimiterOrange", { fg = "#ffb86c" })
    end,
  },

  -- Highlight + jump to matching bracket/keyword (replaces built-in matchparen)
  {
    "andymass/vim-matchup",
    event = "BufReadPost",
    init = function()
      vim.g.matchup_matchparen_offscreen = { method = "popup" } -- show match in popup when off-screen
    end,
  },
}
