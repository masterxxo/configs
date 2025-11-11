return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "rafamadriz/friendly-snippets",
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    require("luasnip.loaders.from_vscode").lazy_load()

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-k>"] = cmp.mapping.select_prev_item(),   -- previous suggestion
        ["<C-j>"] = cmp.mapping.select_next_item(),   -- next suggestion
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),      -- Scroll docs
        ["<C-f>"] = cmp.mapping.scroll_docs(4),       -- Scroll docs
        ["<C-Space>"] = cmp.mapping.complete(),       -- invoke completion
        ["<C-e>"] = cmp.mapping.abort(),              -- close suggestions
        ["<CR>"] = cmp.mapping.confirm({ select = false }), -- confirm suggestion
      }),
      sources = cmp.config.sources({
        { name = "nvim-lsp" },    -- LSP
        { name = "luasnip" },     -- Snippets
        { name = "buffer" },      -- Buffer text
        { name = "path" },        -- File paths
      }),
    })
  end,
}
