-- lua/plugins/lang.lua
-- =====================
-- Optional language-specific plugins
return {
	-- Rust tools
	{
		"simrat39/rust-tools.nvim",
		ft = "rust",
		config = function()
			require("rust-tools").setup({})
		end,
	},
	-- Go extra
	{
		"ray-x/go.nvim",
		ft = "go",
		build = ':lua require("go.install").update_all_sync()',
		config = function()
			require("go").setup()
		end,
	},
	-- Java support (already with jdtls, but this adds debugging)
	{
		"mfussenegger/nvim-jdtls",
		ft = "java",
	},
}
