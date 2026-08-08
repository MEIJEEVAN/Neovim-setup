return {
  "mei/code-runner", -- a dummy name, just a label
  dir = vim.fn.stdpath("config"), -- point to your config directory
  config = function()
    require("code_runner").setup()
  end,
}
