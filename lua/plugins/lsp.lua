-- lua/plugins/lsp.lua
-- LSP, completion, snippets, debugging.
-- Improvements:
--   • Dynamic venv detection (works for ANY project, not just yt-api)
--   • Pyright configured with Django/DRF stubs awareness
--   • Ruff replaces most pyright type-checking for a snappier experience
--   • djls correctly scoped so it never conflicts with pyright on .py files
--   • DAP pythonPath also resolved dynamically per-project
--   • Pyright restarts automatically when you change directory

-- ─── helpers ────────────────────────────────────────────────────────────────

local function find_python()
  local cwd = vim.fn.getcwd()
  local candidates = {
    cwd .. "/.venv/bin/python",
    cwd .. "/venv/bin/python",
    cwd .. "/.env/bin/python",
  }
  for _, p in ipairs(candidates) do
    if vim.fn.executable(p) == 1 then return p end
  end
  local poetry = vim.fn.trim(vim.fn.system("poetry env info -p 2>/dev/null"))
  if poetry ~= "" and vim.fn.isdirectory(poetry) == 1 then
    local pp = poetry .. "/bin/python"
    if vim.fn.executable(pp) == 1 then return pp end
  end
  return vim.fn.exepath("python3") ~= "" and vim.fn.exepath("python3") or vim.fn.exepath("python") or "python3"
end

local function find_extra_paths()
  local python = find_python()
  local raw = vim.fn.trim(
    vim.fn.system(python .. " -c \"import site; print('\\n'.join(site.getsitepackages()))\" 2>/dev/null")
  )
  if raw == "" then return {} end
  local paths = {}
  for line in raw:gmatch("[^\n]+") do
    if vim.fn.isdirectory(line) == 1 then paths[#paths + 1] = line end
  end
  return paths
end

-- ─── shared on_attach ───────────────────────────────────────────────────────

local function on_attach(_, bufnr)
  local map = vim.keymap.set
  local opts = function(desc) return { buffer = bufnr, desc = desc } end
  map("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
  map("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
  map("n", "gr", vim.lsp.buf.references, opts("References"))
  map("n", "gi", vim.lsp.buf.implementation, opts("Go to implementation"))
  map("n", "K", vim.lsp.buf.hover, opts("Hover docs"))
  map("n", "<leader>la", vim.lsp.buf.code_action, opts("Code action"))
  map("n", "<leader>lr", vim.lsp.buf.rename, opts("Rename symbol"))
  map("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, opts("Format buffer"))
  map("n", "[d", vim.diagnostic.goto_prev, opts("Prev diagnostic"))
  map("n", "]d", vim.diagnostic.goto_next, opts("Next diagnostic"))
  map("n", "<leader>ld", vim.diagnostic.open_float, opts("Diagnostic float"))
end

-- ─── diagnostic UI ───────────────────────────────────────────────────────────

vim.diagnostic.config({
  virtual_text = { prefix = "●" },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = "rounded", source = "always" },
})

-- ─── plugin specs ───────────────────────────────────────────────────────────

return {
  -- Mason – installs LSP servers, formatters, linters
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = true,
  },

  -- Mason-LSPconfig bridge (includes auto-reload of pyright on dir change)
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    lazy = false,
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls", "pyright", "ruff", "clangd", "rust_analyzer",
          "gopls", "jdtls", "ts_ls", "html", "cssls", "jsonls",
          "yamlls", "bashls", "dockerls", "terraformls", "sqlls",
        },
        automatic_installation = true,
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup({ on_attach = on_attach })
          end,
          pyright = function()
            require("lspconfig").pyright.setup({
              on_attach = on_attach,
              before_init = function(_, config)
                local python = find_python()
                config.settings.python.pythonPath = python
                config.settings.python.analysis.extraPaths = find_extra_paths()
              end,
              settings = {
                python = {
                  pythonPath = find_python(),
                  analysis = {
                    autoSearchPaths = true,
                    useLibraryCodeForTypes = true,
                    typeCheckingMode = "off",
                    autoImportCompletions = true,
                    diagnosticMode = "openFilesOnly",
                    stubPath = vim.fn.getcwd() .. "/typings",
                    extraPaths = find_extra_paths(),
                    reportMissingModuleSource = "none",
                    reportMissingTypeStubs = "none",
                    reportGeneralTypeIssues = "none",
                  },
                },
              },
            })
          end,
          ruff = function()
            require("lspconfig").ruff.setup({
              on_attach = function(client, bufnr)
                client.server_capabilities.hoverProvider = false
                on_attach(client, bufnr)
              end,
              settings = {
                lint = {
                  select = { "E", "W", "F", "I", "DJ", "UP", "B", "C4" },
                  ignore = { "E501" },
                },
              },
            })
          end,
          djls = function()
            require("lspconfig").djls.setup({
              on_attach = on_attach,
              filetypes = { "htmldjango" },
            })
          end,
          html = function()
            require("lspconfig").html.setup({
              on_attach = on_attach,
              filetypes = { "html" },
            })
          end,
          lua_ls = function()
            require("lspconfig").lua_ls.setup({
              on_attach = on_attach,
              settings = {
                Lua = {
                  runtime = { version = "LuaJIT" },
                  workspace = {
                    checkThirdParty = false,
                    library = vim.api.nvim_get_runtime_file("", true),
                  },
                  diagnostics = { globals = { "vim" } },
                  telemetry = { enable = false },
                },
              },
            })
          end,
        },
      })

      -- Auto‑restart pyright when changing project directory
      vim.api.nvim_create_autocmd("DirChanged", {
        pattern = "*",
        callback = function()
          vim.schedule(function()
            pcall(vim.cmd, "LspRestart pyright")
          end)
        end,
      })
    end,
  },

  -- nvim-lspconfig (must be present for the handlers above)
  { "neovim/nvim-lspconfig", lazy = false },

  -- nvim-cmp
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", priority = 1000 },
          { name = "luasnip", priority = 750 },
          { name = "buffer", priority = 500 },
          { name = "path", priority = 250 },
        }),
      })
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "cmdline" } }),
      })
    end,
  },

  -- LuaSnip
  {
    "L3MON4D3/LuaSnip",
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
      require("custom.snippets").load()
    end,
  },

  -- nvim-dap
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
      "mfussenegger/nvim-dap-python",
    },
    config = function()
      local dap = require("dap")
      require("dap-python").setup(find_python())
      dap.configurations.python = {
        { type = "python", request = "launch", name = "Launch file", program = "${file}", pythonPath = find_python },
        { type = "python", request = "launch", name = "Django runserver", program = "${workspaceFolder}/manage.py",
          args = { "runserver", "--noreload" }, pythonPath = find_python },
        { type = "python", request = "launch", name = "FastAPI (uvicorn)", module = "uvicorn",
          args = { "app.main:app", "--reload" }, pythonPath = find_python },
        { type = "python", request = "launch", name = "Flask", module = "flask",
          env = { FLASK_APP = "app.py" }, args = { "run", "--no-debugger", "--no-reload" }, pythonPath = find_python },
      }
      local dapui = require("dapui")
      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
      local m = vim.keymap.set
      m("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
      m("n", "<leader>dc", dap.continue, { desc = "Continue / start" })
      m("n", "<leader>do", dap.step_over, { desc = "Step over" })
      m("n", "<leader>di", dap.step_into, { desc = "Step into" })
      m("n", "<leader>dO", dap.step_out, { desc = "Step out" })
      m("n", "<leader>dq", dap.terminate, { desc = "Stop debugger" })
      m("n", "<leader>du", dapui.toggle, { desc = "Toggle DAP UI" })
    end,
  },
}
