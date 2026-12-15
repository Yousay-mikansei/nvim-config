-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
---- Neovide (GUI) settings
if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font:h12,Yu Gothic UI:h12"
  vim.g.neovide_opacity = 0.95
  vim.g.neovide_scroll_animation_length = 0.2
  vim.g.neovide_cursor_animation_length = 0.05
  vim.g.neovide_cursor_vfx_particle_lifetime = 1.0
  vim.g.neovide_cursor_vfx_particle_speed = 1.5
  vim.g.neovide_cursor_vfx_mode = "wireframe"

  vim.g.terminal_color_4 = "#8aadf4"
  vim.g.terminal_color_12 = "#b7d0ff"
end
