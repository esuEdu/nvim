return {
  -- Winbar: filename at top of each window (VS Code single-tab style)
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        globalstatus        = false,
        component_separators = "",
        section_separators   = "",
        disabled_filetypes = {
          statusline = { "*" },
          winbar     = { "NvimTree", "lazy", "mason", "toggleterm" },
        },
      },
      sections          = {},
      inactive_sections = {},
      winbar = {
        lualine_c = {
          { "filename", path = 0, symbols = { modified = "  ●", readonly = "  ", unnamed = "[No Name]" },
            color = { fg = "#f8f8f2", bg = "none" } },
        },
        lualine_x = {
          { "diagnostics",
            symbols = { error = " ", warn = " ", hint = "󰠠 ", info = " " },
            diagnostics_color = {
              error = { fg = "#ff5555" },
              warn  = { fg = "#ffcb6b" },
              info  = { fg = "#8be9fd" },
              hint  = { fg = "#50fa7b" },
            },
            color = { bg = "none" } },
        },
      },
      inactive_winbar = {
        lualine_c = {
          { "filename", path = 0, color = { fg = "#6272a4", bg = "none" } },
        },
      },
    },
  },

  -- File explorer — right side, no arrows, clean (VS Code style)
  {
    "nvim-tree/nvim-tree.lua",
    cmd          = { "NvimTreeToggle", "NvimTreeFocus" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      view = { width = 34, side = "right" },
      renderer = {
        root_folder_label = ":t",
        group_empty       = false,
        highlight_git     = true,        -- color filenames by git status
        highlight_opened_files = "name",
        indent_markers = {
          enable = true,
          icons  = { corner = "└", edge = "│", item = "│", bottom = "─", none = " " },
        },
        icons = {
          show          = { folder_arrow = false, git = true },
          git_placement = "after",   -- git icon after the filename
          glyphs = {
            default  = "",
            symlink  = "",
            bookmark = "󰆤",
            folder   = {
              default    = "",
              open       = "",
              empty      = "",
              empty_open = "",
              symlink    = "",
            },
            git = {
              unstaged  = "✦",
              staged    = "✓",
              unmerged  = "",
              renamed   = "➜",
              untracked = "◆",
              deleted   = "✘",
              ignored   = "◌",
            },
          },
        },
      },
      filters  = { dotfiles = false, custom = { ".git", "node_modules", ".cache", ".DS_Store" } },
      git      = { enable = true, ignore = false, show_on_dirs = true, show_on_open_dirs = true },
      actions  = { open_file = { quit_on_open = false } },
    },
  },

  -- Better cmdline / messages / popups
  {
    "folke/noice.nvim",
    event        = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"]                = true,
          ["cmp.entry.get_documentation"]                  = true,
        },
      },
      presets = {
        bottom_search         = true,
        command_palette       = true,
        long_message_to_split = true,
        lsp_doc_border        = true,
      },
    },
  },

  -- Keybinding hints
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = { win = { border = "rounded" } },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.add({
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
        { "<leader>b", group = "Buffer" },
        { "<leader>d", group = "Debug" },
        { "<leader>t", group = "Terminal" },
        { "<leader>c", group = "Code" },
        { "<leader>h", group = "Harpoon" },
        { "<leader>n", group = "NPM" },
        { "<leader>x", group = "Trouble / Xcode" },
        { "<leader>xt", group = "Xcode: test" },
      })
    end,
  },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    main  = "ibl",
    opts  = {
      indent = { char = "│" },
      scope  = { enabled = true },
    },
  },

  { "nvim-tree/nvim-web-devicons", lazy = true },
}
