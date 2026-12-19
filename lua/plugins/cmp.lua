return {
  {
    "saghen/blink.cmp",
    opts = {
      enabled = function()
        return vim.fn.getcmdtype() == ":"
      end,
      completion = {
        ghost_text = { enabled = false },
      },
    },
  },
}
