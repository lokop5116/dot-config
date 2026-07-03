vim.pack.add({

    'https://github.com/Saghen/blink.cmp',
    'https://github.com/saghen/blink.lib',
    'https://github.com/rafamadriz/friendly-snippets'
})

require('blink.cmp').setup({
    keymap = {
        preset = 'default',
        ["<CR>"] = { "accept", "fallback" }
    },

    completion = {
        list = {
            selection = {
                preselect = true,
                auto_insert = false,
            },
        },
        accept = { auto_brackets = { enabled = true }, },

        documentation = { auto_show = true, auto_show_delay_ms = 250 }
    },



    sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

    fuzzy = { implementation = "rust" }
})
