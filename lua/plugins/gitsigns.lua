return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local gitsigns = require("gitsigns")

    gitsigns.setup({
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local keymap = vim.keymap.set
        local opts = { buffer = bufnr }

        keymap("n", "]h", gs.next_hunk, opts)   -- next change
        keymap("n", "[h", gs.prev_hunk, opts)   -- previous change

        keymap("n", "<leader>hs", gs.stage_hunk, opts)    -- stage changes
        keymap("n", "<leader>hr", gs.reset_hunk, opts)    -- reset changes
        keymap("n", "<leader>hS", gs.stage_buffer, opts)  -- stage file
        keymap("n", "<leader>hu", gs.undo_stage_hunk, opts) -- undo stage changes
        keymap("n", "<leader>hR", gs.reset_buffer, opts)  -- reset whole file
        keymap("n", "<leader>hp", gs.preview_hunk, opts)  -- preview changes
        keymap("n", "<leader>hb", gs.blame_line, opts)    -- blame current line
        keymap("n", "<leader>hd", gs.diffthis, opts)      -- diff current file
      end,
    })
  end,
}
