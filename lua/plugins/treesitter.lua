return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
  },
  config = function()
    local treesitter = require("nvim-treesitter.configs")

    treesitter.setup({
      ensure_installed = {
        "javascript",
        "typescript",
        "vue",
        "python",
        "html",
        "css",
        "scss",
        "json",
        "yaml",
        "dockerfile",
        "markdown",
        "lua",
        "vim",
        "cpp",
      },
      auto_install = true,
      highlight = {
        enable = true,
      },
      indent = {
        enable = true
      },
    })
  end,
}
