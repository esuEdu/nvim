local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
  group = "YankHighlight",
  callback = function() vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 }) end,
})

augroup("ResizeSplits", { clear = true })
autocmd("VimResized", {
  group = "ResizeSplits",
  callback = function() vim.cmd("tabdo wincmd =") end,
})

augroup("LastCursorPos", { clear = true })
autocmd("BufReadPost", {
  group = "LastCursorPos",
  callback = function()
    local mark   = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

augroup("CloseWithQ", { clear = true })
autocmd("FileType", {
  group   = "CloseWithQ",
  pattern = { "help", "lspinfo", "man", "notify", "qf", "checkhealth", "mason" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
  end,
})

augroup("NoAutoComment", { clear = true })
autocmd("BufEnter", {
  group    = "NoAutoComment",
  callback = function() vim.opt.formatoptions:remove({ "c", "r", "o" }) end,
})
