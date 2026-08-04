-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Save: Cmd+S (GUI) and Ctrl+S (terminal)
map({ "n", "i", "v" }, "<D-s>", "<Cmd>w<CR><Esc>", { desc = "Save file" })
map({ "n", "i", "v" }, "<C-s>", "<Cmd>w<CR><Esc>", { desc = "Save file" })
