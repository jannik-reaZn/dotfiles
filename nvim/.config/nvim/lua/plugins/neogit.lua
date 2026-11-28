return {
  -- Git interface for status, staging, committing, pushing and pulling.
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
      integrations = { diffview = true },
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
