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

local ft_term_buf = nil
local function toggle_ft_term()
  if ft_term_buf and vim.api.nvim_buf_is_valid(ft_term_buf) then
    local wins = vim.fn.win_findbuf(ft_term_buf)
    if #wins > 0 then
      vim.api.nvim_win_close(wins[1], false)
      return
    end
    vim.cmd("botright 15split")
    vim.api.nvim_win_set_buf(0, ft_term_buf)
  else
    vim.cmd("lcd %:p:h")
    vim.cmd("botright 15split")
    vim.cmd("terminal")
    ft_term_buf = vim.api.nvim_get_current_buf()
  end
  vim.cmd("startinsert")
end
vim.keymap.set("n", "<leader>ft", toggle_ft_term, { desc = "Toggle terminal (bottom) in file dir" })
vim.keymap.set("t", "<C-/>", toggle_ft_term, { desc = "Close terminal" })
vim.keymap.set("t", "<C-_>", toggle_ft_term, { desc = "Close terminal" })

vim.keymap.set("n", "<leader>fr", function()
  Snacks.picker.recent({ focus = "list" })
end, { desc = "Recent files" })
