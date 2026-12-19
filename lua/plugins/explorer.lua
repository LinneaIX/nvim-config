return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            exclude = { "*.exe", "*.txt", "*.out" },
            layout = {
              layout = {
                width = 25,
              },
            },
            win = {
              list = {
                keys = {
                  ["<A-d>"] = { function() vim.cmd("wincmd l") end, mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
    },
  },
}
