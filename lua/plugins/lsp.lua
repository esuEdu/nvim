return {
  {
    "williamboman/mason.nvim",
    cmd   = "Mason",
    build = ":MasonUpdate",
    opts  = {
      ui = {
        border = "rounded",
        icons  = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" },
      },
      ensure_installed = { "gofumpt", "goimports", "delve", "prettier", "stylua", "eslint-lsp" },
    },
    config = function(_, opts)
      require("mason").setup(opts)
      local mr = require("mason-registry")
      mr.refresh(function()
        for _, tool in ipairs(opts.ensure_installed) do
          local ok, p = pcall(mr.get_package, tool)
          if ok and not p:is_installed() then p:install() end
        end
      end)
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed    = { "gopls", "eslint", "lua_ls" },
      automatic_installation = true,
    },
  },

  {
    "neovim/nvim-lspconfig",
    event        = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      -- lazydev: Neovim API types for lua_ls (replaces neodev)
      { "folke/lazydev.nvim", ft = "lua", opts = {} },
    },
    config = function()
      -- Diagnostic signs
      for name, icon in pairs({ Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }) do
        vim.fn.sign_define("DiagnosticSign" .. name, { text = icon, texthl = "DiagnosticSign" .. name, numhl = "" })
      end

      vim.diagnostic.config({
        virtual_text  = { prefix = "●" },
        severity_sort = true,
        float         = { border = "rounded", source = true },
      })

      -- Global: capabilities + rounded borders (0.11 API — no require('lspconfig').setup)
      local capabilities = vim.tbl_deep_extend(
        "force",
        vim.lsp.protocol.make_client_capabilities(),
        require("cmp_nvim_lsp").default_capabilities()
      )

      vim.lsp.config("*", {
        capabilities = capabilities,
        handlers = {
          ["textDocument/hover"] = function(err, result, ctx, cfg)
            return vim.lsp.handlers.hover(err, result, ctx, vim.tbl_extend("force", cfg or {}, { border = "rounded" }))
          end,
          ["textDocument/signatureHelp"] = function(err, result, ctx, cfg)
            return vim.lsp.handlers.signature_help(err, result, ctx, vim.tbl_extend("force", cfg or {}, { border = "rounded" }))
          end,
        },
      })

      -- Go
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            gofumpt     = true,
            staticcheck = true,
            analyses    = { unusedparams = true, shadow = true, ST1000 = false },
          },
        },
      })

      -- ESLint: auto-fix on save
      vim.lsp.config("eslint", {
        on_attach = function(_, bufnr)
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer  = bufnr,
            command = "EslintFixAll",
          })
        end,
      })

      -- Lua
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime    = { version = "LuaJIT" },
            workspace  = { checkThirdParty = false },
            telemetry  = { enable = false },
            completion = { callSnippet = "Replace" },
            hint       = { enable = true },
          },
        },
      })

      -- Swift (ships with Xcode)
      vim.lsp.config("sourcekit", {
        filetypes    = { "swift", "objective-c", "objective-cpp" },
        root_markers = { "Package.swift", "*.xcodeproj", "*.xcworkspace", ".git" },
      })

      vim.lsp.enable({ "gopls", "eslint", "lua_ls", "sourcekit" })
    end,
  },
}
