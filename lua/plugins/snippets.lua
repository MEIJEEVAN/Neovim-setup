return {
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
      -- optionally add any global snippet settings here
    end,
    keys = {
      { "<Tab>", desc = "Expand snippet or jump" },
      { "<S-Tab>", desc = "Jump backward in snippet" },
    },
  },
}
