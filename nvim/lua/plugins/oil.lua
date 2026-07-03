vim.pack.add({

	'https://github.com/stevearc/oil.nvim'

})

require("oil").setup({

	keymaps = {
		["l"] = {
			"actions.select",
			opts = { close = false },
		},

		["h"] = { "actions.parent", mode = "n" },
		["q"] = { "actions.close", mode = "n" },

	},

	view_options = {

		show_hidden = true,

		is_always_hidden = function(name, bufnr)
			if name == ".." then
				return true
			else
				return false
			end
		end,
	},

	float = {
		padding = 8,
		preview_split = "below",
	}

})
