return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- ty is the Python language server (see config/options.lua). Keep pylsp off
        -- even if it is installed in Mason, as installed servers get enabled automatically.
        pylsp = { enabled = false },
      },
    },
  },
}
