return {
  "mg979/vim-visual-multi",
  branch = "master",
  init = function()
    -- Optional: custom mappings
    vim.g.VM_default_mappings = 0          -- disable defaults if you want
    vim.g.VM_leader = "\\"                  -- default leader key
  end,
  keys = {
    -- Use Ctrl+N (like VS Code) to select next occurrence
    { "<C-n>", mode = { "n", "v" } },
    -- Use <C-Down> / <C-Up> to add vertical cursors (similar to Alt+Click dragging)
    { "<C-Down>", mode = "n" },
    { "<C-Up>", mode = "n" },
  },
}
