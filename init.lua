-- ~/.config/nvim/init.lua
-- ============================================================
--  KICKSTART MODERN IDE CONFIG
--  Full mouse, gorgeous UI, Git/GitHub, live server,
--  code runner for 10+ languages, project tree on the right
-- ============================================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Core settings
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Plugins (lazy will load everything from lua/plugins/)
require("lazy").setup("plugins")

-- ═══════════════════════════════════════════════════════════
--  Set up custom modules (code runner, live server)
--  These run after lazy has loaded all plugins, so plenary
--  and other dependencies are already available.
-- ═══════════════════════════════════════════════════════════
require("custom.code_runner").setup()
require("custom.live_server").setup()
