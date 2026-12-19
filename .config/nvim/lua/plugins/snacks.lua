return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          grep = {
            args = { "--glob", "!*_test.go" },
          },
        },
      },
    },
  },
}
