local vim = vim

require("plugins")
require("config.keymaps")
require("config.opts")


vim.lsp.enable("lua_ls")
vim.lsp.enable("clangd")
vim.lsp.enable("ruff")
vim.lsp.enable("cssls")

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config('cssls', {
    capabilities = capabilities,
})

vim.lsp.config('html', {
    capabilities = capabilities,
})

vim.cmd("colorscheme kanagawa")

vim.cmd("packadd nvim.undotree")
