-- lua/plugins/git.lua
-- ====================
return {
	-- Git signs in the gutter
	{
		"lewis6991/gitsigns.nvim",
		event = "BufReadPre",
		config = function()
			require("gitsigns").setup({
				signs = {
					add = { text = "▎" },
					change = { text = "▎" },
					delete = { text = "" },
					topdelete = { text = "" },
					changedelete = { text = "▎" },
				},
				on_attach = function(bufnr)
					local gs = package.loaded.gitsigns
					local map = vim.keymap.set
					map("n", "<leader>gb", gs.toggle_current_line_blame, { buffer = bufnr, desc = "Toggle git blame" })
					map("n", "<leader>gd", gs.diffthis, { buffer = bufnr, desc = "Diff this" })
					map("n", "<leader>gD", function()
						gs.diffthis("~")
					end, { buffer = bufnr, desc = "Diff against last commit" })
					map("n", "<leader>gp", gs.preview_hunk, { buffer = bufnr, desc = "Preview hunk" })
					map("n", "<leader>gr", gs.reset_hunk, { buffer = bufnr, desc = "Reset hunk" })
					map("v", "<leader>gr", function()
						gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
					end, { buffer = bufnr, desc = "Reset visual hunk" })
					map("n", "<leader>gs", gs.stage_hunk, { buffer = bufnr, desc = "Stage hunk" })
					map("v", "<leader>gs", function()
						gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
					end, { buffer = bufnr, desc = "Stage visual hunk" })
					map("n", "<leader>gu", gs.undo_stage_hunk, { buffer = bufnr, desc = "Undo stage hunk" })
				end,
			})
		end,
	},

	-- Git fugitive (full Git inside Vim)
	{
		"tpope/vim-fugitive",
		keys = {
			{ "<leader>gg", "<cmd>Git<cr>", desc = "Git status (fugitive)" },
			{ "<leader>gc", "<cmd>Git commit<cr>", desc = "Git commit" },
			{ "<leader>gP", "<cmd>Git push<cr>", desc = "Git push" },
			{ "<leader>gl", "<cmd>Git pull<cr>", desc = "Git pull" },
		},
	},

	-- Diffview (visual diff history)
	{
		"sindrets/diffview.nvim",
		keys = {
			{ "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Open diffview" },
			{ "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
		},
		config = true,
	},

	-- Octo.nvim (GitHub issues, PRs, reviews)
	{
		"pwntester/octo.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		cmd = { "Octo" },
		keys = {
			{ "<leader>O", "<cmd>Octo<cr>", desc = "Octo (GitHub)" },
		},
		config = function()
			require("octo").setup({
				suppress_missing_scope = {
					projects_v2 = true,
				},
			})
		end,
	},
}
