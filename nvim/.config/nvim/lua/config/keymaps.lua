-- Loaded by LazyVim on the VeryLazy event, after its own keymaps, so these override them:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Ctrl+h/j/k/l (move between splits and tmux panes) is set in lua/plugins/tmux.lua.

vim.keymap.set("i", "jj", "<Esc>", { desc = "Leave insert mode" })

-- <leader>w saves. LazyVim's window keys move from <leader>w to <leader>W
-- (the which-key group is renamed in lua/plugins/ui.lua).
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
-- Delete LazyVim's <leader>wd / <leader>wm, otherwise <leader>w waits to see if a "d" or "m" follows.
for _, lhs in ipairs({ "<leader>wd", "<leader>wm" }) do
  pcall(vim.keymap.del, "n", lhs)
end
-- No remap = true (unlike LazyVim): <C-W> is mapped to "close buffer" below.
vim.keymap.set("n", "<leader>Wd", "<C-W>c", { desc = "Delete Window" })
vim.keymap.set("n", "<leader>Wm", function() Snacks.zen.zoom() end, { desc = "Zoom Window" })

-- Ctrl+w closes the buffer, like closing a tab in VS Code. This replaces the native
-- Ctrl+w window commands in normal mode (use <leader>W) and delete-word in insert mode.
vim.keymap.set({ "n", "i" }, "<C-w>", function() Snacks.bufdelete() end, { desc = "Close buffer" })
-- Delete the mappings that start with <C-W>, otherwise Ctrl+w waits to see if another key follows:
-- Neovim's <C-W>d / <C-W><C-D> (diagnostic popup, also on <leader>cd) and which-key's <C-W><Space>.
for _, lhs in ipairs({ "<C-W><Space>", "<C-W><C-D>", "<C-W>d" }) do
  pcall(vim.keymap.del, "n", lhs)
end
vim.keymap.set("n", "<leader>ba", function() Snacks.bufdelete.all() end, { desc = "Close all buffers" })

-- Ctrl+b toggles the file explorer, like VS Code. Closing it from inside the explorer
-- is configured in lua/plugins/ui.lua.
vim.keymap.set({ "n", "i" }, "<C-b>", function()
  local explorer = Snacks.picker.get({ source = "explorer" })[1]
  if explorer then
    explorer:close()
  else
    Snacks.explorer({ cwd = LazyVim.root() })
  end
end, { desc = "Toggle explorer" })

-- Ctrl+p finds files, like VS Code (same as <leader><space>)
vim.keymap.set("n", "<C-p>", function() Snacks.picker.files({ cwd = LazyVim.root() }) end, { desc = "Find files" })

-- Shift+Tab goes to the previous buffer (LazyVim: <S-h> previous, <S-l> next)
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })

-- Visual mode: Shift+j / Shift+k move the selected lines down / up, re-indent them and keep the
-- selection. Replaces visual J (join lines) and K (keyword lookup).
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })

-- Windows Terminal is set up to send Shift+Enter as Alt+Enter (OpenCode uses it for new lines).
-- Without this, Alt+Enter in insert mode would act as Esc + Enter. remap = true so that it does
-- whatever Enter does, e.g. accept a completion.
vim.keymap.set({ "i", "c" }, "<M-CR>", "<CR>", { remap = true, desc = "Enter (Shift+Enter)" })
