-- lua/plugins/tools.lua
-- Terminal, REST client, database, image rendering.

return {
	-- Terminal (toggleterm)
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ "<C-\\>", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
			{ "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Floating terminal" },
		},
		opts = {
			size = 20,
			open_mapping = [[<C-\>]],
			hide_numbers = true,
			shade_terminals = true,
			start_in_insert = true,
			insert_mappings = true,
			persist_size = true,
			direction = "horizontal",
			close_on_exit = true,
		},
	},

	-- REST client (Kulala)
	{
		"mistweaverco/kulala.nvim",
		ft = { "http", "rest" },
		keys = { { "<leader>rr", "<cmd>lua require('kulala').run()<cr>", desc = "Run request" } },
		config = function()
			require("kulala").setup({})
		end,
	},

	-- Database (vim-dadbod + UI)
	{
		"tpope/vim-dadbod",
		cmd = { "DB", "DBUIToggle" },
	},
	{
		"kristijanhusak/vim-dadbod-ui",
		dependencies = { "tpope/vim-dadbod", "kristijanhusak/vim-dadbod-completion" },
		cmd = { "DBUIToggle", "DBUI", "DBUIFind" },
		config = function()
			vim.g.db_ui_use_nerd_fonts = 1
		end,
	},

	-- Image rendering (image.nvim)
	{
		"3rd/image.nvim",
		event = "VeryLazy",
		config = function()
			require("image").setup({
				backend = "kitty",
				integrations = {
					markdown = { enabled = true, clear_in_insert_mode = false },
					neorg = { enabled = true },
					html = { enabled = true },
				},
				max_width = 100,
				max_height = 12,
			})
		end,
	},
}
