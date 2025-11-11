return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    { "antosha417/nvim-lsp-file-operations", config = true },
  },
  config = function()
    local cmp_nvim_lsp = require("cmp_nvim_lsp")
    local keymap = vim.keymap.set

    local on_attach = function(client, bufnr)
      local opts = { noremap = true, silent = true, buffer = bufnr }

      keymap("n", "gd", vim.lsp.buf.definition, opts)     -- Go to definition
      keymap("n", "gD", vim.lsp.buf.declaration, opts)    -- Go to declaration
      keymap("n", "gi", vim.lsp.buf.implementation, opts) -- Go to implementation
      keymap("n", "gr", vim.lsp.buf.references, opts)     -- Find references
      keymap("n", "K", vim.lsp.buf.hover, opts)           -- Hover documentation
      keymap("n", "<leader>rn", vim.lsp.buf.rename, opts) -- Rename
      keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)  -- Code action
    end

    local capabilities = cmp_nvim_lsp.default_capabilities()
    local default_config = {
      on_attach = on_attach,
      capabilities = capabilities,
    }

    -- JS/TS + Vue
    vim.lsp.config("ts_ls", vim.tbl_extend("force", default_config, {
      filetypes = { "typescript", "javascript", "typescriptreact", "javascriptreact", "vue" },
    }))

    -- Python
    vim.lsp.config("pyright", default_config)

    -- HTML
    vim.lsp.config("html", default_config)
    
    -- CSS
    vim.lsp.config("cssls", default_config)

    -- Tailwind
    vim.lsp.config("tailwindcss", default_config)
    -- C++
    vim.lsp.config("clangd", default_config)

    vim.lsp.enable({ "ts_ls", "pyright", "html", "cssls", "tailwindcss", "clangd" })

  end,
}
