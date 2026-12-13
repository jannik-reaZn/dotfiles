return {
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
  {
    "folke/tokyonight.nvim",
    opts = {
      -- No background: the terminal's background (and its transparency) shows through
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        -- Markdown headings: bold text in one color per level, without the tinted background
        -- tokyonight gives them. render-markdown's heading colors (RenderMarkdownH1-6) link to
        -- these groups, so this covers both the rendered and the raw (insert mode) view.
        local colors = { c.blue, c.magenta, c.green, c.yellow, c.cyan, c.fg_dark }
        for i, color in ipairs(colors) do
          hl["@markup.heading." .. i .. ".markdown"] = { fg = color, bold = true }
        end
      end,
    },
  },
}
