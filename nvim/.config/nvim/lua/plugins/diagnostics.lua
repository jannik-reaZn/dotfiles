-- Show the full diagnostic message below the cursor line instead of
-- truncated inline virtual text that runs off the window.
return {
  "neovim/nvim-lspconfig",
  opts = {
    diagnostics = {
      virtual_text = false,
      virtual_lines = { current_line = true },
    },
  },
}
