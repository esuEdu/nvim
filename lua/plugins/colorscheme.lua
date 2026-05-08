-- Exact Dracula+ palette from Ghostty + lazygit + starship
-- purple=#c792ea  blue=#82aaff  green=#50fa7b  yellow=#ffcb6b
-- red=#ff5555     cyan=#8be9fd  pink=#ff79c6   comment=#6272a4
-- fg=#f8f8f2      bg=transparent

return {
  "Mofiqul/dracula.nvim",
  lazy     = false,
  priority = 1000,
  config = function()
    require("dracula").setup({
      transparent_bg = true,
      italic_comment = true,
      overrides = function()
        return {
          -- ── Base ──────────────────────────────────────────────────────────
          Normal      = { fg = "#f8f8f2", bg = "none" },
          NormalNC    = { fg = "#f8f8f2", bg = "none" },
          NormalFloat = { bg = "none" },
          FloatBorder = { fg = "#c792ea", bg = "none" },
          Comment     = { fg = "#6272a4", italic = true },

          -- ── Syntax ────────────────────────────────────────────────────────
          Function    = { fg = "#82aaff", bold = true },
          Keyword     = { fg = "#ff79c6" },
          Statement   = { fg = "#ff79c6" },
          Conditional = { fg = "#ff79c6" },
          Repeat      = { fg = "#ff79c6" },
          Type        = { fg = "#8be9fd" },
          StorageClass = { fg = "#8be9fd" },
          String      = { fg = "#f1fa8c" },
          Character   = { fg = "#f1fa8c" },
          Number      = { fg = "#bd93f9" },
          Boolean     = { fg = "#bd93f9" },
          Constant    = { fg = "#bd93f9" },
          Operator    = { fg = "#ff79c6" },
          Special     = { fg = "#ffb86c" },
          Identifier  = { fg = "#f8f8f2" },

          -- ── Treesitter ────────────────────────────────────────────────────
          ["@function"]           = { fg = "#82aaff", bold = true },
          ["@function.method"]    = { fg = "#82aaff" },
          ["@function.builtin"]   = { fg = "#8be9fd" },
          ["@keyword"]            = { fg = "#ff79c6" },
          ["@keyword.function"]   = { fg = "#ff79c6" },
          ["@keyword.return"]     = { fg = "#ff79c6" },
          ["@type"]               = { fg = "#8be9fd" },
          ["@type.builtin"]       = { fg = "#8be9fd" },
          ["@string"]             = { fg = "#f1fa8c" },
          ["@number"]             = { fg = "#bd93f9" },
          ["@boolean"]            = { fg = "#bd93f9" },
          ["@constant"]           = { fg = "#bd93f9" },
          ["@operator"]           = { fg = "#ff79c6" },
          ["@variable"]           = { fg = "#f8f8f2" },
          ["@variable.builtin"]   = { fg = "#ff79c6" },
          ["@parameter"]          = { fg = "#ffb86c" },
          ["@property"]           = { fg = "#f8f8f2" },
          ["@comment"]            = { fg = "#6272a4", italic = true },
          ["@punctuation.bracket"]= { fg = "#f8f8f2" },
          ["@tag"]                = { fg = "#ff79c6" },
          ["@tag.attribute"]      = { fg = "#50fa7b" },
          ["@tag.delimiter"]      = { fg = "#6272a4" },

          -- ── UI chrome ─────────────────────────────────────────────────────
          SignColumn   = { bg = "none" },
          FoldColumn   = { bg = "none" },
          EndOfBuffer  = { fg = "#44475a", bg = "none" },
          StatusLine   = { bg = "none" },
          StatusLineNC = { bg = "none" },
          WinBar       = { fg = "#f8f8f2", bg = "none" },
          WinBarNC     = { fg = "#6272a4", bg = "none" },
          WinSeparator = { fg = "#44475a", bg = "none" },
          CursorLine   = { bg = "#44475a" },
          CursorLineNr = { fg = "#c792ea", bold = true },
          LineNr       = { fg = "#6272a4" },
          Visual       = { bg = "#44475a" },

          -- ── Completion ────────────────────────────────────────────────────
          Pmenu    = { fg = "#f8f8f2", bg = "#21222c" },
          PmenuSel = { fg = "#282a36", bg = "#c792ea", bold = true },

          -- ── Telescope ─────────────────────────────────────────────────────
          TelescopeBorder    = { fg = "#c792ea", bg = "none" },
          TelescopeNormal    = { bg = "none" },
          TelescopeSelection = { bg = "#44475a" },
          TelescopeMatching  = { fg = "#50fa7b", bold = true },

          -- ── nvim-notify ───────────────────────────────────────────────────
          NotifyBackground  = { bg = "#21222c" },
          NotifyERRORBorder = { fg = "#ff5555", bg = "#21222c" },
          NotifyWARNBorder  = { fg = "#ffcb6b", bg = "#21222c" },
          NotifyINFOBorder  = { fg = "#8be9fd", bg = "#21222c" },
          NotifyDEBUGBorder = { fg = "#6272a4", bg = "#21222c" },
          NotifyTRACEBorder = { fg = "#c792ea", bg = "#21222c" },
          NotifyERRORBody   = { bg = "#21222c" },
          NotifyWARNBody    = { bg = "#21222c" },
          NotifyINFOBody    = { bg = "#21222c" },
          NotifyDEBUGBody   = { bg = "#21222c" },
          NotifyTRACEBody   = { bg = "#21222c" },

          -- ── nvim-tree structure ───────────────────────────────────────────
          NvimTreeNormalNC          = { bg = "none" },
          NvimTreeWinSeparator      = { fg = "#44475a", bg = "none" },
          NvimTreeIndentMarker      = { fg = "#44475a" },
          NvimTreeRootFolder        = { fg = "#c792ea", bold = true },  -- purple (starship branch color)
          NvimTreeFolderName        = { fg = "#82aaff" },               -- blue  (starship dir color)
          NvimTreeOpenedFolderName  = { fg = "#82aaff", bold = true },
          NvimTreeEmptyFolderName   = { fg = "#6272a4" },
          NvimTreeSymlinkFolderName = { fg = "#8be9fd" },
          NvimTreeFileName          = { fg = "#f8f8f2" },
          NvimTreeExecFile          = { fg = "#50fa7b", bold = true },
          NvimTreeSymlink           = { fg = "#8be9fd" },
          NvimTreeSpecialFile       = { fg = "#ffb86c" },
          -- git status — matches lazygit + starship git colors exactly
          NvimTreeGitDirty          = { fg = "#ffcb6b" },   -- modified  → starship modified color
          NvimTreeGitStaged         = { fg = "#50fa7b" },   -- staged    → starship staged color
          NvimTreeGitNew            = { fg = "#50fa7b" },   -- untracked → starship untracked (green)
          NvimTreeGitDeleted        = { fg = "#ff5555" },   -- deleted   → starship/lazygit red
          NvimTreeGitRenamed        = { fg = "#8be9fd" },   -- renamed   → cyan
          NvimTreeGitMerge          = { fg = "#ff79c6" },   -- conflict  → pink
          NvimTreeGitIgnored        = { fg = "#6272a4" },   -- ignored   → comment grey

          -- ── Diagnostics ───────────────────────────────────────────────────
          DiagnosticError = { fg = "#ff5555" },
          DiagnosticWarn  = { fg = "#ffcb6b" },
          DiagnosticInfo  = { fg = "#8be9fd" },
          DiagnosticHint  = { fg = "#50fa7b" },
        }
      end,
    })
    vim.cmd("colorscheme dracula")
  end,
}
