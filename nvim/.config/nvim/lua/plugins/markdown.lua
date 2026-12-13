return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      -- Headings: no colored bar behind them (the text colors are set in colorscheme.lua)
      heading = { backgrounds = {} },
      -- When the plugin is not rendering (insert mode), show the raw text: no hidden backticks
      -- or ** on any line. The plugin sets 'conceallevel' itself on every mode change, so the
      -- value has to be set here, not in options.lua.
      win_options = { conceallevel = { default = 0 } },
      -- Code blocks: no background and no colored border lines, only the syntax colors
      code = { disable_background = true, highlight_border = false },
    },
  },

  -- markdownlint: use the rules in markdownlint.jsonc (next to init.lua)
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          args = { "--config", vim.fn.stdpath("config") .. "/markdownlint.jsonc", "-" },
        },
      },
    },
  },
}
