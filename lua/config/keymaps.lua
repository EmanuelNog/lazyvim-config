-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Comment selected lines with <leader>/
vim.keymap.set("n", "<leader>/", "gcc", { desc = "Comment line", remap = true })
vim.keymap.set("x", "<leader>/", "gc", { desc = "Comment selection", remap = true })

-- Change <leader>w to save file (override default window management)
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
vim.keymap.set("x", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
