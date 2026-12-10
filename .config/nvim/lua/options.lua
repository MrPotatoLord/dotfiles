require "nvchad.options"

-- add yours here!
vim.opt.relativenumber = true
vim.o.winbar = "%t"
-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
vim.wo.foldmethod = "expr"
vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.wo.foldlevel = 99
-- vim.opt.foldenable = false
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Automatically enter insert (terminal) mode when switching to or opening a terminal
vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter", "WinEnter" }, {
  desc = "Enter insert mode in terminal buffers",
  group = vim.api.nvim_create_augroup("terminal-auto-insert", { clear = true }),
  pattern = "term://*",
  callback = function()
    if vim.bo.buftype == "terminal" then
      vim.cmd.startinsert()
    end
  end,
})
