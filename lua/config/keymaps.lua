-- lua/config/keymaps.lua
-- =======================
-- Leader key and global mappings
-- =======================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Save & quit
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Quit all without saving" })

-- Window navigation (Ctrl+hjkl) – also mouse resize works natively
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize windows with arrow keys + Ctrl
map("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase height" })
map("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease height" })
map("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease width" })
map("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase width" })

-- Tab navigation
map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New tab" })
map("n", "<leader>tc", "<cmd>tabclose<cr>", { desc = "Close tab" })
map("n", "<S-l>", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<S-h>", "<cmd>tabprevious<cr>", { desc = "Previous tab" })

-- Clear search highlight
map("n", "<leader>nh", "<cmd>nohl<cr>", { desc = "Clear search highlight" })

-- Move lines up/down
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Decrease indent" })
map("v", ">", ">gv", { desc = "Increase indent" })

-- Fish terminal (floating)
map("n", "<leader>tf", function()
	require("toggleterm").exec("fish", { direction = "horizontal" })
end, { desc = "Fish terminal" })

-- Bash terminal (floating)
map("n", "<leader>tb", function()
	require("toggleterm").exec("bash", { direction = "horizontal" })
end, { desc = "Bash terminal" })

-- Toggle between dark/light variants of the current theme
vim.keymap.set("n", "<leader>td", function()
	local current = vim.g.colors_name or "tokyonight"
	local variants = {
		tokyonight = { dark = "tokyonight-night", light = "tokyonight-day" },
		catppuccin = { dark = "catppuccin-mocha", light = "catppuccin-latte" },
		gruvbox = { dark = "gruvbox", light = "gruvbox-light" },
		nightfox = { dark = "nightfox", light = "dayfox" },
	}
	for base, pair in pairs(variants) do
		if current:find(base) then
			local target = (current == pair.dark) and pair.light or pair.dark
			vim.cmd("colorscheme " .. target)
			vim.notify("Switched to " .. target)
			return
		end
	end
	vim.notify("No known dark/light pair for " .. current)
end, { desc = "Toggle theme dark/light" })
