local vim = vim

vim.diagnostic.config({
    -- virtual_lines = { current_line = true }
    -- virtual_text = { current_line = true }
    virtual_text = true,
    underline = true
})

vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.swapfile = false

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

vim.opt.timeoutlen = 220
