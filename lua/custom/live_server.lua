-- lua/custom/live_server.lua
-- ===========================
-- Starts a live-server (npm global package) for the current web project.
-- Requires: npm install -g live-server
-- Now uses clean job tracking (no broken jobwait checks).

local M = {}

local live_server_job = nil

function M.start()
  local path = vim.fn.expand("%:p:h")
  if vim.fn.executable("live-server") == 0 then
    vim.notify("live-server not installed. Run: npm install -g live-server", vim.log.levels.ERROR)
    return
  end

  -- Kill previous instance if any
  if live_server_job then
    vim.fn.jobstop(live_server_job)
    live_server_job = nil
  end

  local cmd = "live-server --port=5500 --no-browser " .. path
  vim.notify("Starting live-server on port 5500 for " .. path)

  -- Open a terminal split and send the command
  vim.cmd("belowright 10split | terminal")
  live_server_job = vim.b.terminal_job_id
  vim.fn.chansend(live_server_job, cmd .. "\n")
  vim.cmd("startinsert")
end

function M.stop()
  if live_server_job then
    vim.fn.jobstop(live_server_job)
    live_server_job = nil
    vim.notify("live-server stopped")
  else
    vim.notify("No live-server running", vim.log.levels.WARN)
  end
end

function M.setup()
  vim.api.nvim_create_user_command("LiveServerStart", M.start, {})
  vim.api.nvim_create_user_command("LiveServerStop", M.stop, {})
  vim.keymap.set("n", "<leader>ls", M.start, { desc = "Start live server" })
  vim.keymap.set("n", "<leader>lS", M.stop, { desc = "Stop live server" })
end

return M
