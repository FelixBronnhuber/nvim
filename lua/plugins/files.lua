local oil = require("oil")
oil.setup {
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
	columns = {
		"icon",
	},
	preview_split = "right",
	float = {
		border = "single",
		preview_split = "right",
		padding = 4,
		override = function(conf)
			conf.zindex = 51
			return conf
		end
	},
}
vim.keymap.set('n', '<A-e>', oil.toggle_float, { desc = "Toggle Oil Float" })
vim.keymap.set('n', '<leader>so', ":Oil<CR>", { desc = "Oil" })

local fluoride = require("fluoride")
fluoride.setup {
	window = {
		border = "single",
	},
}
vim.keymap.set('n', '<A-\'>', fluoride.toggle, { desc = "Toggle Fluoride" })
