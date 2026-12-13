return {
  -- Ctrl+h/j/k/l moves between Neovim splits and, at the edge of Neovim, on to the next tmux pane.
  -- The tmux side is in tmux/.config/tmux/tmux.conf.
  -- Keys defined in a plugin spec take precedence over LazyVim's Ctrl+h/j/k/l window keys.
  {
    "christoomey/vim-tmux-navigator",
    init = function()
      vim.g.tmux_navigator_no_mappings = 1 -- only the four keys below, not the plugin's extra Ctrl+\
    end,
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<CR>", desc = "Go to left window/pane" },
      { "<C-j>", "<cmd>TmuxNavigateDown<CR>", desc = "Go to lower window/pane" },
      { "<C-k>", "<cmd>TmuxNavigateUp<CR>", desc = "Go to upper window/pane" },
      { "<C-l>", "<cmd>TmuxNavigateRight<CR>", desc = "Go to right window/pane" },
    },
  },
}
