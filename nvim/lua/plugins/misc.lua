vim.pack.add({
    'https://github.com/abecodes/tabout.nvim',
    'https://github.com/nvim-mini/mini.pairs',
    'https://github.com/folke/flash.nvim',
    'https://github.com/nvim-mini/mini.surround',
    'https://github.com/code-biscuits/nvim-biscuits'
})


require("tabout").setup()

require("mini.pairs").setup({
    {
        mappings = {
            add = '<leader>sa',
            delete = '<leader>sd',
            find = '<leader>sf',      -- find = 'sf',
            find_left = '<leader>sF', -- find_left = 'sF',
            highlight = '<leader>sh', -- highlight = 'sh',
            replace = '',             -- replace = 'sr',

            suffix_last = 'l',
            suffix_next = 'n',
        },
    }
})

require("flash").setup({
    search = { mode = "search" }
})

require("mini.surround").setup()
require('nvim-biscuits').setup()
