# nvim

Personal Neovim config built from scratch with [lazy.nvim](https://github.com/folke/lazy.nvim). Dracula theme, VS Code-style UI (no statusline, winbar only), tuned for Go, TypeScript, Swift, and Lua.

## Features

- **Plugin manager** — lazy.nvim with lazy-loading by default
- **Colorscheme** — Dracula
- **LSP** — Mason + nvim-lspconfig for Go (`gopls`), TypeScript/JS (`eslint`), Lua (`lua_ls`), Swift (`sourcekit`)
- **Completion** — nvim-cmp
- **Formatting** — conform.nvim (`gofumpt`/`goimports`, `prettier`, `stylua`)
- **Syntax** — Treesitter (folding via native Treesitter API)
- **Fuzzy finding** — Telescope + project switcher
- **File tree** — nvim-tree (right side, VS Code-style)
- **Git** — LazyGit + gitsigns
- **Debugging** — nvim-dap + dap-ui + dap-go
- **Navigation** — Harpoon 2
- **Terminal** — ToggleTerm (float / horizontal / vertical)
- **UI** — Noice, which-key, indent-blankline, dashboard
- **Extras** — auto-brackets, undotree, Trouble diagnostics, xcode.nvim

## Key mappings

Leader key: `<Space>`

| Key | Action |
|-----|--------|
| `jk` | Exit insert mode |
| `<C-hjkl>` | Navigate windows |
| `<S-h>` / `<S-l>` | Prev / next buffer |
| `<leader>e` | Toggle file tree |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fp` | Projects |
| `<leader>gg` | LazyGit |
| `<leader>cf` | Format file |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `gd` / `gr` / `K` | Definition / references / hover |
| `[d` / `]d` | Prev / next diagnostic |
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | DAP continue |
| `<leader>ha` | Harpoon add |
| `<leader>hh` | Harpoon menu |
| `<leader>1-4` | Harpoon jump 1–4 |
| `<leader>tf` | Float terminal |
| `<C-s>` | Save |

## Requirements

- Neovim >= 0.11
- Git
- A [Nerd Font](https://www.nerdfonts.com/) (config uses JetBrainsMono Nerd Font)
- Language toolchains as needed: Go, Node, Xcode

## Install

```bash
git clone https://github.com/eduardovra/nvim ~/.config/nvim
nvim  # lazy.nvim bootstraps and installs everything on first launch
```
