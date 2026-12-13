return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- Include dotfiles (e.g. .github/, .env.example) in file search and grep
          files = { hidden = true },
          grep = { hidden = true },
          explorer = {
            layout = { layout = { position = "right" } },
            -- Ctrl+b also closes the explorer while it has focus (instead of scrolling the preview),
            -- so the toggle in config/keymaps.lua works from inside it too.
            win = {
              input = { keys = { ["<C-b>"] = { "close", mode = { "i", "n" } } } },
              list = { keys = { ["<C-b>"] = "close" } },
            },
          },
        },
      },
    },
  },

  -- Always show the buffer tabs at the top. LazyVim hides them while only one buffer is open.
  { "akinsho/bufferline.nvim", opts = { options = { always_show_bufferline = true } } },

  -- which-key: move LazyVim's "windows" group from <leader>w to <leader>W (<leader>w saves).
  -- LazyVim's group proxies to <C-w>, which would now run "close buffer" (config/keymaps.lua),
  -- so the new group only has <leader>Wd, <leader>Wm and 0-9 to jump to another window.
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.spec[1] = vim.tbl_filter(function(item)
        return item[1] ~= "<leader>w"
      end, opts.spec[1] or {})
      table.insert(opts.spec, {
        "<leader>W",
        group = "windows",
        expand = function()
          return require("which-key.extras").expand.win()
        end,
      })
    end,
  },
}
