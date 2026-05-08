return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys    = { { "<C-\\>", desc = "Toggle terminal" } },
    opts    = {
      open_mapping    = [[<C-\>]],
      hide_numbers    = true,
      start_in_insert = true,
      direction       = "float",
      close_on_exit   = true,
      shell           = vim.o.shell,
      size = function(term)
        if term.direction == "horizontal" then return 15
        elseif term.direction == "vertical" then return math.floor(vim.o.columns * 0.4)
        end
      end,
      float_opts = { border = "rounded", winblend = 3 },
    },
  },
}
