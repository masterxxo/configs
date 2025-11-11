return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local nvimtree = require("nvim-tree")
    
    nvimtree.setup({
      view = {
        side = "right",
        width = 40,
      },
      renderer = {
        indent_markers = {
          enable = true,
        },
        icons = {
          glyphs = {
            folder = {
              arrow_closed = "›",
              arrow_open = "∨",
            },
          },
        },
      },
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
      filters = {
        custom = { ".DS_Store", "node_modules", ".git" },
      },
      git = {
        ignore = false,
      },
    })
    
    -- Transparent background for nvim-tree
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "NvimTree",
      callback = function()
        vim.cmd([[
          highlight NvimTreeNormal guibg=NONE ctermbg=NONE
          highlight NvimTreeNormalNC guibg=NONE ctermbg=NONE
          highlight NvimTreeEndOfBuffer guibg=NONE ctermbg=NONE
          highlight NvimTreeVertSplit guibg=NONE ctermbg=NONE
        ]])

        vim.opt_local.fillchars = { eob = " " }
      end,
    })

    -- Auto close when nvim-tree is the last window
    vim.api.nvim_create_autocmd("QuitPre", {
      callback = function()
        local tree_wins = {}
        local floating_wins = {}
        local wins = vim.api.nvim_list_wins()

        for _, w in ipairs(wins) do
          local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
          if bufname:match("NvimTree_") ~= nil then
            table.insert(tree_wins, w)
          end
          if vim.api.nvim_win_get_config(w).relative ~= '' then
            table.insert(floating_wins, w)
          end
        end
        if 1 == #wins - #floating_wins - #tree_wins then
          for _, w in ipairs(tree_wins) do
            vim.api.nvim_win_close(w, true)
          end
        end
      end
    })
  end,
}
