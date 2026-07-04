-- lua/plugins/navigation.lua
-- ===========================
return {
	-- Telescope (fuzzy finder everywhere)
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
			{ "<leader>fB", "<cmd>Telescope buffers<cr>", desc = "Find buffers" }, -- changed from fb to fB
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
			{ "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },
		},
		config = function()
			require("telescope").setup({
				defaults = {
					mappings = {
						i = {
							["<C-j>"] = "move_selection_next",
							["<C-k>"] = "move_selection_previous",
							["<C-n>"] = false,
							["<C-p>"] = false,
						},
					},
					file_ignore_patterns = { "node_modules", ".git/" },
				},
			})
			-- Load the fzf extension after setup (it will be available thanks to the dependency)
			pcall(function()
				require("telescope").load_extension("fzf")
			end)
		end,
	},

	-- Faster sorting for Telescope using fzf
	{
		"nvim-telescope/telescope-fzf-native.nvim",
		build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release",
		dependencies = { "nvim-telescope/telescope.nvim" },
		lazy = true,
	},

	-- File browser inside Telescope (create/delete/rename files)
	{
		"nvim-telescope/telescope-file-browser.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>fb", "<cmd>Telescope file_browser<cr>", desc = "File browser" },
		},
		config = function()
			require("telescope").load_extension("file_browser")
		end,
	},

	-- Neo-tree (file tree on the RIGHT side by default)
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		keys = {
			{ "<leader>ee", "<cmd>Neotree toggle right<cr>", desc = "Toggle file tree (right)" },
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true,
				window = {
					position = "right", -- <<=== FILE TREE ON THE RIGHT
					width = 35,
					mappings = {
						["<2-LeftMouse>"] = "open",
						["<cr>"] = "open",
						["o"] = "open",
						["s"] = "open_vsplit", -- open in a vertical split
						["S"] = "open_split", -- open in a horizontal split
					},
				},
				filesystem = {
					filtered_items = {
						hide_dotfiles = false,
						hide_gitignored = false,
						hide_by_name = { ".DS_Store" },
					},
					follow_current_file = { enabled = true },
				},
			})
			-- Open tree automatically when starting nvim in a directory
			vim.api.nvim_create_autocmd("VimEnter", {
				callback = function()
					if vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
						require("neo-tree.command").execute({ action = "show" })
					end
				end,
			})
		end,
	},

	-- Symbols outline (optional, like a code map)
	{
		"simrat39/symbols-outline.nvim",
		keys = { { "<leader>cs", "<cmd>SymbolsOutline<cr>", desc = "Symbols outline" } },
		config = true,
	},
}
