-- lua/plugins/editor.lua
-- Editing enhancements: treesitter, autopairs, comments, indentation,
-- formatting (conform) and linting (nvim-lint).

return {
	-- Treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		lazy = false,
		opts = {
			ensure_installed = {
				"lua",
				"vim",
				"vimdoc",
				"python",
				"javascript",
				"typescript",
				"html",
				"css",
				"json",
				"yaml",
				"markdown",
				"c",
				"cpp",
				"rust",
				"go",
				"java",
				"bash",
				"sql",
				"dockerfile",
				"toml",
			},
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
		},
	},
	-- Autopairs
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
	},
	-- Commenting
	{
		"numToStr/Comment.nvim",
		event = "VeryLazy",
		config = true,
	},
	-- Indent guides
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = "VeryLazy",
		opts = { scope = { enabled = false } },
	},
	-- Formatting (conform.nvim)
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "Format buffer",
			},
		},
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					python = { "ruff_format" },
					javascript = { "prettierd" },
					typescript = { "prettierd" },
					go = { "gofmt" },
					rust = { "rustfmt" },
					-- add more as needed
				},
				format_on_save = {
					timeout_ms = 500,
					lsp_format = "fallback",
				},
			})
		end,
	},
	-- Linting
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPost", "BufWritePost", "InsertLeave" },
		config = function()
			require("lint").linters_by_ft = {
				python = { "ruff" },
				javascript = { "eslint_d" },
				typescript = { "eslint_d" },
				dockerfile = { "hadolint" },
				-- etc
			}
			vim.api.nvim_create_autocmd({ "BufWritePost" }, {
				callback = function()
					require("lint").try_lint()
				end,
			})
		end,
	},
	-- nvim-spectre – project‑wide find & replace
	{
		"windwp/nvim-spectre",
		keys = {
			{ "<leader>sr", "<cmd>Spectre<cr>", desc = "Replace in project" },
		},
		config = true,
	},
	-- -- Codeium – free AI autocompletion
	-- {
	-- 	"Exafunction/codeium.vim",
	-- 	event = "BufEnter",
	-- 	config = function()
	-- 		-- Change keybind to your liking (default is <C-g>)
	-- 		vim.keymap.set("i", "<C-g>", function()
	-- 			return vim.fn["codeium#Accept"]()
	-- 		end, { expr = true, desc = "Accept Codeium" })
	-- 		vim.keymap.set("i", "<C-;>", function()
	-- 			return vim.fn["codeium#CycleOrComplete"]()
	-- 		end, { expr = true, desc = "Cycle/Complete Codeium" })
	-- 		vim.keymap.set("i", "<C-x>", function()
	-- 			return vim.fn["codeium#Clear"]()
	-- 		end, { expr = true, desc = "Clear Codeium" })
	-- 	end,
	-- },
}
