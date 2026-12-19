return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      {
        "<leader>e",
        function()
          require("oil").toggle_float(LazyVim.root())
        end,
        desc = "File explorer (root dir)",
      },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },
}
