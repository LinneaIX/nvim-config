vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter", "WinEnter" }, {
  callback = function()
    vim.opt_local.winbar = nil
  end,
})

vim.schedule(function()
  Snacks.terminal()
  Snacks.explorer()
  vim.cmd("stopinsert")
end)
