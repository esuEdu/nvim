return {
  {
    "akinsho/toggleterm.nvim",
    lazy = false,   -- keymaps must be available without opening a swift file first
    config = function()
      -- toggleterm base config (merged with terminal.lua's opts)
      require("toggleterm").setup({
        open_mapping    = [[<C-\>]],
        hide_numbers    = true,
        start_in_insert = true,
        direction       = "float",
        close_on_exit   = true,
        shell           = vim.o.shell,
        float_opts      = { border = "rounded", winblend = 3 },
        size = function(term)
          if term.direction == "horizontal" then return 18
          elseif term.direction == "vertical" then return math.floor(vim.o.columns * 0.4)
          end
        end,
      })

      local xcode = require("xcode")
      local map   = vim.keymap.set

      map("n", "<leader>xb", xcode.build,         { desc = "Xcode: build" })
      map("n", "<leader>xr", xcode.build_and_run, { desc = "Xcode: build & run" })
      map("n", "<leader>xc", xcode.clean,         { desc = "Xcode: clean" })
      map("n", "<leader>xi", xcode.info,          { desc = "Xcode: info" })
      map("n", "<leader>xs", xcode.select_scheme, { desc = "Xcode: select scheme" })
      map("n", "<leader>xd", xcode.select_device, { desc = "Xcode: select simulator" })
    end,
  },
}
