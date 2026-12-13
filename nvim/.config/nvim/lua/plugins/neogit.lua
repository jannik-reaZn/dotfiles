return {
  -- Git interface for status, staging, committing, pushing and pulling.
  -- Diffs open in diffview.nvim (Neogit detects it on its own).
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    keys = {
      { "<leader>gn", "<cmd>Neogit<CR>", desc = "Neogit: status" },
    },
    opts = {
      -- In the status buffer, | opens the file in a vertical split (like LazyVim's <leader>|)
      mappings = { status = { ["|"] = "VSplitOpen" } },
    },
  },

  {
    "sindrets/diffview.nvim",
    keys = {
      { "<leader>gq", "<cmd>DiffviewClose<CR>", desc = "Diffview: close" },
    },
  },
}
