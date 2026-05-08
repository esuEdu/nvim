return {
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha   = require("alpha")
      local dash    = require("alpha.themes.dashboard")

      -- Header
      dash.section.header.val = {
        "                                                     ",
        "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
        "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
        "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
        "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
        "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
        "                                                     ",
      }

      -- Buttons
      dash.section.buttons.val = {
        dash.button("p", "  Projects",     "<cmd>Telescope projects<cr>"),
        dash.button("f", "  Find file",    "<cmd>Telescope find_files<cr>"),
        dash.button("r", "  Recent files", "<cmd>Telescope oldfiles<cr>"),
        dash.button("g", "  Live grep",    "<cmd>Telescope live_grep<cr>"),
        dash.button("n", "  New file",     "<cmd>enew<cr>"),
        dash.button("l", "  Lazy",         "<cmd>Lazy<cr>"),
        dash.button("q", "  Quit",         "<cmd>qa<cr>"),
      }

      -- Footer
      dash.section.footer.val = "  Ready."
      dash.section.footer.opts.hl = "Comment"

      -- Colors (re-use highlight groups from colorscheme)
      dash.section.header.opts.hl  = "Function"   -- blue bold (#82aaff)
      dash.section.buttons.opts.hl = "Type"        -- cyan (#8be9fd)

      -- Spacing
      dash.config.layout = {
        { type = "padding", val = 4 },
        dash.section.header,
        { type = "padding", val = 2 },
        dash.section.buttons,
        { type = "padding", val = 1 },
        dash.section.footer,
      }

      alpha.setup(dash.config)

      -- Close alpha when a real file is opened
      vim.api.nvim_create_autocmd("User", {
        pattern = "AlphaReady",
        callback = function()
          vim.opt_local.laststatus = 0
          vim.api.nvim_create_autocmd("BufUnload", {
            buffer   = 0,
            callback = function() vim.opt.laststatus = 0 end,
          })
        end,
      })
    end,
  },
}
