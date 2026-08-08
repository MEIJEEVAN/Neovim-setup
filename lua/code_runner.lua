-- lua/code_runner.lua
-- Smart code runner that detects virtual environments (Python) and uses a terminal.
-- Supports: python, lua, javascript, typescript, c, cpp, rust, go, java, bash, r
local M = {}

-- Helper to find a Python venv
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
  c = function()
    local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
    local outfile = vim.fn.tempname() .. ".out"
    return "gcc " .. filepath .. " -o " .. outfile .. " && " .. outfile
  end,
  cpp = function()
    local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
    local outfile = vim.fn.tempname() .. ".out"
    return "g++ " .. filepath .. " -o " .. outfile .. " && " .. outfile
  end,
  rust = function()
    local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
    local outfile = vim.fn.tempname() .. ".out"
    return "rustc " .. filepath .. " -o " .. outfile .. " && " .. outfile
  end,
  go = "go run %",
  java = function()
    local filepath = vim.fn.expand("%:p")
    local dir = vim.fn.fnamemodify(filepath, ":h")
    local filename = vim.fn.fnamemodify(filepath, ":t")
    local classname = vim.fn.fnamemodify(filepath, ":t:r")

    -- Detect package declaration
    local lines = vim.fn.readfile(filepath, "", 1) -- read first line
    local pkg = nil
    if lines and #lines > 0 then
      pkg = lines[1]:match("^%s*package%s+([%w%.]+)")
    end
    local qualified = pkg and (pkg .. "." .. classname) or classname

    local esc_dir = vim.fn.shellescape(dir)
    local esc_filename = vim.fn.shellescape(filename)

    return "cd " .. esc_dir .. " && javac " .. esc_filename .. " && java -cp . " .. qualified
  end,
  sh = "bash %",
  r = "Rscript %",
}

function M.run_current_file()
  local ft = vim.bo.filetype
  local runner = runners[ft]
  if not runner then
    vim.notify("No runner for " .. ft, vim.log.levels.WARN)
    return
  end
  local filepath = vim.fn.shellescape(vim.fn.expand("%:p"))
  local cmd
  if type(runner) == "function" then
    cmd = runner()
  else
    -- For string runners, replace % with the escaped full file path
    cmd = runner:gsub("%%", filepath)
  end
  -- Keep the terminal open after execution (works on zsh/bash)
  cmd = cmd .. " ; echo 'Press Enter to close...' && read"
  -- Open a horizontal split terminal
  vim.cmd("belowright 15split | terminal " .. cmd)
  vim.cmd("startinsert")
end

function M.setup()
  vim.api.nvim_create_user_command("CodeRun", M.run_current_file, {})
  vim.keymap.set("n", "<leader>rr", M.run_current_file, { desc = "Run current file" })
end

return M
