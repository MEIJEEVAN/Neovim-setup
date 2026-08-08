-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Theme cycling (safe, doesn't touch LazyVim internals)
local themes = {
  "tokyonight-moon",
  "catppuccin-mocha",
  "gruvbox",
  "nightfox",
  "habamax",
}

local function cycle_theme()
  local current = vim.g.colors_name
  local idx = nil
  for i, t in ipairs(themes) do
    if current == t then
      idx = i
      break
    end
  end
  idx = (idx or 0) % #themes + 1
  local next_theme = themes[idx]
  vim.cmd.colorscheme(next_theme)
  vim.notify("Theme: " .. next_theme)
end

vim.api.nvim_create_user_command("ThemeNext", cycle_theme, {})
vim.keymap.set("n", "<leader>tt", cycle_theme, { desc = "Next theme" })
