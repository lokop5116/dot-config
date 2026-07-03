local vim = vim

vim.g.mapleader = " "

local keybind = vim.keymap

local opts = { silent = true }

require("plugins.misc")

local flash = require("flash")

keybind.set({ "n", "x", "o" }, "s", function()
	flash.jump()
end, { desc = "Flash" })

keybind.set({ "n", "x", "o" }, "S", function()
	flash.treesitter()
end, { desc = "Flash Treesitter" })

keybind.set("n", "<leader>qq", ":q!<CR>", opts)
keybind.set("n", "<leader>ww", ":w<CR>", opts)

keybind.set("n", "<leader>bd", ":bd<CR>", opts)

keybind.set("n", "H", ":BufferLineCyclePrev<CR>", opts)
keybind.set("n", "<tab>H", ":BufferLineMovePrev<CR>", opts)

keybind.set("n", "L", ":BufferLineCycleNext<CR>", opts)
keybind.set("n", "<tab>L", ":BufferLineMoveNext<CR>", opts)

keybind.set("n", "<leader>e", ":Oil --float ", opts)

keybind.set("n", "<leader>sf", ":lua vim.lsp.buf.format()<CR>:w<CR>", opts)

keybind.set("n", "gd", vim.lsp.buf.definition, opts)
keybind.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
