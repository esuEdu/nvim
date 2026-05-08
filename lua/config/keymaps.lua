local map = vim.keymap.set

map("i", "jk", "<ESC>", { desc = "Exit insert mode" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-Up>",    ":resize +2<CR>",         { silent = true })
map("n", "<C-Down>",  ":resize -2<CR>",          { silent = true })
map("n", "<C-Left>",  ":vertical resize -2<CR>", { silent = true })
map("n", "<C-Right>", ":vertical resize +2<CR>", { silent = true })

-- Buffers
map("n", "<S-h>",      ":bprevious<CR>", { silent = true, desc = "Prev buffer" })
map("n", "<S-l>",      ":bnext<CR>",     { silent = true, desc = "Next buffer" })
map("n", "<leader>bd", ":bdelete<CR>",   { desc = "Delete buffer" })

-- Better j/k
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Move lines
map("n", "<A-j>", ":m .+1<CR>==",      { silent = true })
map("n", "<A-k>", ":m .-2<CR>==",      { silent = true })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true })

-- Indent keep selection
map("v", "<", "<gv")
map("v", ">", ">gv")

map("n", "<Esc>", ":noh<CR>",                    { desc = "Clear search" })
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save" })
map("n", "<leader>q", ":q<CR>",                  { desc = "Quit" })
map("n", "<leader>Q", ":qa!<CR>",                { desc = "Force quit all" })

-- File tree
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })
map("n", "<leader>o", ":NvimTreeFocus<CR>",  { desc = "Focus file tree" })

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>",           { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",            { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",              { desc = "Buffers" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>",             { desc = "Recent files" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>",            { desc = "Help" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<cr>",          { desc = "Diagnostics" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", { desc = "Symbols" })

-- LSP
map("n", "gd",         vim.lsp.buf.definition,     { desc = "Definition" })
map("n", "gD",         vim.lsp.buf.declaration,    { desc = "Declaration" })
map("n", "gr",         vim.lsp.buf.references,     { desc = "References" })
map("n", "gi",         vim.lsp.buf.implementation, { desc = "Implementation" })
map("n", "K",          vim.lsp.buf.hover,          { desc = "Hover" })
map("n", "<leader>ca", vim.lsp.buf.code_action,    { desc = "Code action" })
map("n", "<leader>rn", vim.lsp.buf.rename,         { desc = "Rename" })
map("n", "<leader>ld", vim.diagnostic.open_float,  { desc = "Line diagnostics" })
map("n", "[d",         vim.diagnostic.goto_prev,   { desc = "Prev diagnostic" })
map("n", "]d",         vim.diagnostic.goto_next,   { desc = "Next diagnostic" })

-- Format
map("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format" })

-- Projects
map("n", "<leader>fp", "<cmd>Telescope projects<cr>", { desc = "Projects" })

-- Git
map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })

-- macOS-style shortcuts (Cmd key — requires terminal to forward <D-*>)
map({ "n", "v" },        "<D-s>", "<cmd>w<cr><esc>",            { desc = "Save" })
map("n",                 "<D-z>", "u",                           { desc = "Undo" })
map("n",                 "<D-y>", "<C-r>",                       { desc = "Redo" })
map({ "n", "i", "v" },  "<D-v>", '<cmd>set paste<cr>"+p<cmd>set nopaste<cr>', { desc = "Paste" })
map("v",                 "<D-c>", '"+y',                         { desc = "Copy" })
map("v",                 "<D-x>", '"+d',                         { desc = "Cut" })
map("n",                 "<D-a>", "ggVG",                        { desc = "Select all" })

-- Terminal
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>",      { desc = "Float terminal" })
map("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", { desc = "Horizontal terminal" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>",   { desc = "Vertical terminal" })
map("t", "<Esc>",      "<C-\\><C-n>",                              { desc = "Exit terminal" })

-- DAP
map("n", "<leader>db", "<cmd>DapToggleBreakpoint<cr>",           { desc = "Breakpoint" })
map("n", "<leader>dc", "<cmd>DapContinue<cr>",                   { desc = "Continue" })
map("n", "<leader>di", "<cmd>DapStepInto<cr>",                   { desc = "Step into" })
map("n", "<leader>do", "<cmd>DapStepOver<cr>",                   { desc = "Step over" })
map("n", "<leader>dO", "<cmd>DapStepOut<cr>",                    { desc = "Step out" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "DAP UI" })

-- Harpoon
map("n", "<leader>ha", function() require("harpoon"):list():add() end,                              { desc = "Harpoon add" })
map("n", "<leader>hh", function() local h = require("harpoon") h.ui:toggle_quick_menu(h:list()) end, { desc = "Harpoon menu" })
map("n", "<leader>1",  function() require("harpoon"):list():select(1) end, { desc = "Harpoon 1" })
map("n", "<leader>2",  function() require("harpoon"):list():select(2) end, { desc = "Harpoon 2" })
map("n", "<leader>3",  function() require("harpoon"):list():select(3) end, { desc = "Harpoon 3" })
map("n", "<leader>4",  function() require("harpoon"):list():select(4) end, { desc = "Harpoon 4" })
