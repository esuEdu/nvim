local opt = vim.opt

opt.number         = true
opt.relativenumber = true
opt.cursorline     = true
opt.signcolumn     = "yes"
opt.colorcolumn    = ""
opt.scrolloff      = 8
opt.sidescrolloff  = 8
opt.termguicolors  = true
opt.cmdheight      = 1
opt.showmode       = false
opt.laststatus     = 0        -- no statusline (VS Code style)
opt.showtabline    = 0        -- no tabline
opt.pumheight      = 10
opt.fillchars      = { eob = " " }

-- Font — matches Ghostty: JetBrainsMono Nerd Font, size 13
-- (ignored in terminal mode, applies to GUI clients like Neovide)
opt.guifont = "JetBrainsMono Nerd Font:h13"

-- Cursor shapes per mode (mode indicator without statusline)
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250"

opt.tabstop     = 2
opt.shiftwidth  = 2
opt.expandtab   = true
opt.smartindent = true

opt.ignorecase = true
opt.smartcase  = true
opt.hlsearch   = true
opt.incsearch  = true

opt.swapfile = false
opt.backup   = false
opt.undofile = true
opt.undodir  = vim.fn.stdpath("data") .. "/undo"

opt.splitbelow = true
opt.splitright = true

opt.completeopt = { "menu", "menuone", "noselect" }
opt.updatetime  = 250
opt.timeoutlen  = 400
opt.clipboard   = "unnamedplus"
opt.mouse       = "a"
opt.wrap        = false

-- Folding via built-in treesitter API (no plugin dependency)
opt.foldmethod = "expr"
opt.foldexpr   = "v:lua.vim.treesitter.foldexpr()"
opt.foldenable = false
opt.foldlevel  = 99
