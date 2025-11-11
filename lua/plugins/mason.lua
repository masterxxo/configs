return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    local mason = require("mason")
    local mason_lspconfig = require("mason-lspconfig")
    
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
      ensure_installed = {
        "ts_ls",      -- TypeScript/JavaScript
        "pyright",    -- Python
        "html",       -- HTML
        "cssls",      -- CSS
        "tailwindcss",-- Tailwindcss
        "clangd",     -- C++
      },
    })
  end,
}
