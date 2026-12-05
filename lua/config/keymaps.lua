-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "<C-v>", "<C-r>+", { desc = "クリップボードから貼り付け" })
vim.keymap.set("c", "<C-v>", function()
  return vim.fn.getreg("+")
end, { expr = true, desc = "クリップボードから貼り付け" })
vim.keymap.set("t", "<C-v>", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<C-\\><C-N>"+pi', true, false, true), "n", false)
end, { desc = "クリップボードから貼り付け" })
