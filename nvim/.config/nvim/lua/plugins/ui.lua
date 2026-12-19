return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- Include dotfiles (e.g. .github/, .env.example) in file search and grep
          files = { hidden = true },
          grep = { hidden = true },
        },
      },
      -- The file explorer is oil.nvim (lua/plugins/oil.lua)
      explorer = { enabled = false },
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
      -- Remove in place: spec[1] also holds `mode = { "n", "x" }`, which a copying filter would
      -- turn into a mapping of the key n.
      local groups = opts.spec[1]
      for i = #groups, 1, -1 do
        if groups[i][1] == "<leader>w" then
          table.remove(groups, i)
        end
      end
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
