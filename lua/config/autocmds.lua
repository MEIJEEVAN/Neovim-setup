-- lua/config/autocmds.lua
-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`

require("code_runner").setup()

local default_colorscheme = vim.g.lazyvim_colorscheme or "tokyonight-moon"

-- Helper to apply the correct theme and refresh UI plugins
local function apply_theme(theme)
  vim.cmd.colorscheme(theme)
  -- Refresh lualine (statusline)
  pcall(function()
    local ok, lualine = pcall(require, "lualine")
    if ok then
      lualine.setup()
    end
  end)
  -- Refresh bufferline (tabline)
  pcall(function()
    local ok, bufferline = pcall(require, "bufferline")
    if ok then
      bufferline.setup()
    end
  end)
end

-- Automatically switch theme based on the current buffer’s extension
vim.api.nvim_create_autocmd({ "BufWinEnter", "WinEnter" }, {
  callback = function()
    -- Ignore non‑normal buffers (floating windows, terminals, popups, etc.)
    -- This prevents accidental theme switches when entering a completion
    -- popup, command‑line window, or any other buffer that has no filename.
    if vim.bo.buftype ~= "" then
      return
    end

    local ext = vim.fn.expand("<afile>:e")
    if ext == "txt" then
      if vim.g.colors_name ~= "gruvbox" then
        apply_theme("gruvbox")
      end
    else
      if vim.g.colors_name ~= default_colorscheme then
        apply_theme(default_colorscheme)
      end
    end
  end,
})

-- Change folder icon and name to, for example, teal
vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { fg = "#ffb86c" })
vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = "#ffb86c" })
