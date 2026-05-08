return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts  = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs  = package.loaded.gitsigns
        local map = function(l, r, desc)
          vim.keymap.set("n", l, r, { buffer = bufnr, desc = desc })
        end
        map("]h", gs.next_hunk, "Next hunk")
        map("[h", gs.prev_hunk, "Prev hunk")
        map("<leader>ghs", gs.stage_hunk,   "Stage hunk")
        map("<leader>ghr", gs.reset_hunk,   "Reset hunk")
        map("<leader>ghp", gs.preview_hunk, "Preview hunk")
        map("<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame line")
        map("<leader>ghd", gs.diffthis, "Diff this")
      end,
    },
  },

  {
    "kdheepak/lazygit.nvim",
    cmd          = { "LazyGit", "LazyGitConfig", "LazyGitCurrentFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
  },
}
