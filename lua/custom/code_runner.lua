-- lua/custom/code_runner.lua
-- Smart code runner that detects virtual environments and uses them.
-- Walks up directories to find .venv, handles spaces, and pauses after execution.

local M = {}

local function find_venv_python(start_dir)
	local dir = start_dir
	while dir ~= "/" do
		local candidate = dir .. "/.venv/bin/python"
		if vim.fn.executable(candidate) == 1 then
			return candidate
		end
		dir = vim.fn.fnamemodify(dir, ":h")
	end
	return nil
end

local runners = {
	python = function()
		local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
		local file_dir = vim.fn.fnamemodify(vim.fn.expand("%:p"), ":h")
		local venv_python = find_venv_python(file_dir)
		if venv_python then
			return venv_python .. " " .. filepath
		end
		if vim.fn.executable("python3") == 1 then
			return "python3 " .. filepath
		else
			return "python " .. filepath
		end
	end,
	lua = "lua %",
	javascript = "node %",
	typescript = "npx ts-node %",
	c = "gcc % -o /tmp/a.out && /tmp/a.out",
	cpp = "g++ % -o /tmp/a.out && /tmp/a.out",
	rust = "rustc % -o /tmp/a.out && /tmp/a.out",
	go = "go run %",
	java = "javac % && java -cp . %:r",
	sh = "bash %",
}

function M.run_current_file()
	local ft = vim.bo.filetype
	local runner = runners[ft]
	if not runner then
		vim.notify("No runner for " .. ft, vim.log.levels.WARN)
		return
	end
	local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
	local cmd = type(runner) == "function" and runner() or runner:gsub("%%", filepath)
	-- Keep terminal open so you can see the result
	cmd = cmd .. " ; echo 'Press any key to close...' && read -n1"
	vim.cmd("belowright 15split | terminal " .. cmd)
	vim.cmd("startinsert")
end

function M.setup()
	vim.api.nvim_create_user_command("CodeRun", M.run_current_file, {})
	vim.keymap.set("n", "<leader>cr", M.run_current_file, { desc = "Run current file" })
end

return M
