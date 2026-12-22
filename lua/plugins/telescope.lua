require("todo-comments").setup {}

local telescope = require("telescope")
local builtin = require('telescope.builtin')
local actions = require('telescope.actions')

telescope.setup {
	defaults = {
		layout_config = { width = 0.91 },
		color_devicons = true,
		borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
	}
}

telescope.load_extension("ui-select")
telescope.load_extension("todo-comments")
vim.keymap.set('n', '<leader> ', builtin.buffers, { desc = 'Telescope opened buffers' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>sv', function()
	builtin.find_files({
		attach_mappings = function(_, _)
			actions.select_default:replace(actions.select_vertical)
			return true
		end,
	})
end, { desc = 'Telescope find files (split)' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>sK', builtin.keymaps, { desc = 'Telescope keymap' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = 'Telescope git branches' })
vim.keymap.set('n', '<leader>gs', builtin.git_status, { desc = 'Telescope git status' })
vim.keymap.set('n', '<leader>gS', builtin.git_stash, { desc = 'Telescope git stashes' })
vim.keymap.set('n', '<leader>sq', function()
	builtin.diagnostics({ wrap_results = true, line_width = "full" })
end, { desc = 'Telescope dianostics' })
vim.keymap.set('n', 'z=', builtin.spell_suggest, { noremap = true, desc = 'Telescope spell suggest' })
vim.keymap.set("n", "<leader>st", "<cmd>TodoTelescope<CR>", { desc = "Telescope: search TODO/FIX/NOTE" })

vim.keymap.set(
	"n",
	"<Leader>sd",
	telescope.extensions.telescope_words.search_dictionary,
	{ desc = "Telescope: search dictionary" }
)
vim.keymap.set(
	"n",
	"<Leader>sD",
	telescope.extensions.telescope_words.search_thesaurus,
	{ desc = "Telescope: search thesaurus" }
)

require("neoclip").setup {
	enable_persistent_history = true,
}
telescope.load_extension('neoclip')
vim.keymap.set(
	"n",
	"<Leader>h",
	telescope.extensions.neoclip.default,
	{ desc = "Telescope: search yank clipboard (history)" }
)
