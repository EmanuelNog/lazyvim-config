-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Comment selected lines with <leader>+
vim.keymap.set("n", "<leader>+", "gcc", { desc = "Comment line", remap = true })
vim.keymap.set("x", "<leader>+", "gc", { desc = "Comment selection", remap = true })

-- Switch to visual block mode when pressing Ctrl+v in visual mode
vim.keymap.set("v", "<C-v>", "<C-v>", { desc = "Switch to visual block mode" })
