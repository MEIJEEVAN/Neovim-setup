return {
  {
    "malick-tammal/inscom.nvim",
    opts = {
      styles_menu = true,

      tag = true,
      tags_menu = true,

      tags = {
        "TODO",
        "FIXME",
        "NOTE",
        "IMPORTANT",
        "REFACTOR",
      },
    },

    keys = {
      {
        "<leader>ch",
        "<cmd>Inscom<cr>",
        desc = "Insert Comment Header",
      },
    },
  },
}
