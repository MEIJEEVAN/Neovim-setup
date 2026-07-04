-- lua/plugins/ui.lua
-- ===================
return {
	-- Theme collection – pick your favourite
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("tokyonight-night")
			-- You can switch later with :lua require("plugins.ui").switch_theme()
		end,
	},
	{ "catppuccin/nvim", name = "catppuccin" },
	{ "ellisonleao/gruvbox.nvim" },
	{ "EdenEast/nightfox.nvim" },

	-- Lualine (beautiful statusline)
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				options = {
					icons_enabled = true,
					theme = "auto",
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
				},
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch", "diff", "diagnostics" },
					lualine_c = { { "filename", path = 1 } },
					lualine_x = { "encoding", "fileformat", "filetype" },
					lualine_y = { "progress" },
					lualine_z = { "location" },
				},
			})
		end,
	},

	-- Bufferline (tabs at the top)
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({
				options = {
					mode = "tabs",
					separator_style = "slant",
					always_show_bufferline = true,
					show_buffer_close_icons = true,
					show_close_icon = true,
					color_icons = true,
				},
			})
		end,
	},

	-- Dashboard (start screen)
	{
		"goolord/alpha-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")
			dashboard.section.header.val = {
				[[   ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗]],
				[[   ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║]],
				[[   ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║]],
				[[   ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
				[[   ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║]],
				[[   ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
				[[                                                                             ]],
				[[                                                                             ]],
				[[            \ ]],
				[[             \         __  __ _____ ___    _ _____ _______     ___    _   _ ]],
				[[             |\       |  \/  | ____|_ _|  | | ____| ____\ \   / / \  | \ | |]],
				[[             /|       | |\/| |  _|  | |_  | |  _| |  _|  \ \ / / _ \ |  \| |]],
				[[            /'|       | |  | | |___ | | |_| | |___| |___  \ V / ___ \| |\  |]],
				[[          ,' //       |_|  |_|_____|___\___/|_____|_____|  \_/_/   \_\_| \_|]],
				[[        ,'..`/                         ]],
				[[       /   '/                Let's Code Mei!!  Work Hard!!             _...._.---._]],
				[[     /:   ,'                                                         .' ,--. ,--.  \]],
				[[   ,'    ,                                                           | /... /...|  |,..._]],
				[[  ,'    /                                   _..---------..__         \.\_O_/  O /  '     \]],
				[[ .'  _, /                 .---..._       ,-'  __.-.....__   '-  ___.-----._'---'     ,'  |]],
				[[ |-`'  (                  |       `--..,'_,-''   '.     `''"-._( .-.'.--.         _.'   /]],
				[[ |      \                 |  ,.__     /,'  |      |      \     \ | / |  /      ,,'  __ /]],
				[[ |     .`.               /  .'  _)--..'    |       |     '\     \`  ..--:`     _.--' \]],
				[[ |   .'  .-.__           |  |,-' _.-\      |       |      |     |`\''''''''_.-'   ,' (]],
				[[  \         ,-`''-- =--::|   \-'|    |     |       |      |     | `'.....-' .,:-'  |  \]],
				[[   `.    ,  /  /     '`. |   |  |    |     |       |      |     |  \__.-` `..      \   \]],
				[[    '.  /  /  /         '|   |  |    [     |       |       |    |    ,       '._    |  |]],
				[[      `.  /  | .--------'    `-. |   '     |       |       |    |,L______       `--..   \]],
				[[        ``.  | \               |-^---''".  |      |       .'    |.'      ``-..._         \]],
				[[           `.-..\.__...---....,'-.....--'`'"-........_____|.. `'                `'`--..../]],
				[[-------------------------------------------------------------------------------------------]],
			}
			-- ===== Live Clock =====
			dashboard.section.clock = {
				type = "text",
				val = "",
				opts = { position = "center", hl = "Comment" },
			}
			-- ===== Buttons =====
			dashboard.section.buttons.val = {
				dashboard.button("e", "  New file", "<cmd>ene<CR>"),
				dashboard.button("f", "  Find file", function()
					require("telescope.builtin").find_files()
				end),
				dashboard.button("r", "  Recent files", function()
					require("telescope.builtin").oldfiles()
				end),
				dashboard.button("s", "  Restore Session", "<cmd>SessionLoad<CR>"),
				dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
			}
			-- ===== Footer =====
			dashboard.section.footer = {
				type = "text",
				val = { " " },
				opts = { position = "center", hl = "Comment" },
			}

			-- ===== Layout =====
			local layout = {
				{ type = "padding", val = 1 },
				dashboard.section.header,
				{ type = "padding", val = 2 },
				dashboard.section.clock,
				{ type = "padding", val = 1 },
				dashboard.section.buttons,
				{ type = "padding", val = 1 },
				dashboard.section.footer,
			}
			--alpha.setup(dashboard.config)
			alpha.setup({
				layout = layout,
				opts = {
					margin = 5,
					redraw_on_resize = true,
					-- update clock every second
					setup = function()
						vim.fn.timer_start(1000, function()
							if vim.bo.filetype == "alpha" then
								local time = os.date("%H:%M:%S")
								dashboard.section.clock.val = time
								pcall(vim.cmd.AlphaRedraw)
							end
						end, { ["repeat"] = -1 })
					end,
				},
			})
		end,
	},

	-- Which‑key (popup showing keybindings)
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			require("which-key").setup()
			-- Register all our custom groups
			require("which-key").add({
				{ "<leader>c", group = "Code" },
				{ "<leader>g", group = "Git" },
				{ "<leader>l", group = "LSP" },
				{ "<leader>s", group = "Search" },
				{ "<leader>t", group = "Toggle" },
				{ "<leader>w", group = "Workspace" },
			})
		end,
	},
	-- Theme switcher (cycles through installed themes, handles variants)
	{
		"nvim-lua/plenary.nvim",
		cmd = "ThemeNext",
		config = function()
			vim.api.nvim_create_user_command("ThemeNext", function()
				local themes = { "tokyonight", "catppuccin", "gruvbox", "nightfox" }
				local current = vim.g.colors_name or "tokyonight"

				-- Find which base theme the current variant belongs to
				local idx = nil
				for i, base in ipairs(themes) do
					if vim.startswith(current, base) then
						idx = i
						break
					end
				end

				-- If no match, default to the first theme
				if not idx then
					idx = 0 -- wrap to 0 so that next index becomes 1
				end

				-- Cycle to the next base theme
				local next_theme = themes[idx % #themes + 1]
				vim.cmd("colorscheme " .. next_theme)
				vim.notify("Switched to " .. next_theme)
			end, {})
		end,
	},
}
