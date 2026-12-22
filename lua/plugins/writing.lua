local icons = require('config.icons')

-- Spellcheck
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = { '*.tex', '*.typ', '*.md' },
	command = 'setlocal spell spelllang=en_us'
})

vim.keymap.set('n', '<leader>vs', function()
	if vim.wo.spell then
		vim.wo.spell = false
		vim.notify(icons.x .. ' Disabled spellcheck', vim.log.levels.INFO)
	else
		vim.wo.spell = true
		vim.opt_local.spelllang = { 'en_us' }
		vim.notify(icons.checkmark .. 'Enabled spellcheck', vim.log.levels.INFO)
	end
end, { desc = 'Toggle spellcheck' })

-- Markdown and Typst
require("render-markdown").setup {
	file_types = { "markdown", "codecompanion" },
	overrides = {
		filetype = {
			markdown = {},
			codecompanion = {},
		}
	}
}

require("typst-preview").setup {}
vim.keymap.set('n', '<leader>tp', ':TypstPreview<CR>', { desc = 'View typst preview' })

-- CSV
require("csvview").setup {}
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.csv",
	command = "CsvViewEnable",
})

vim.api.nvim_create_user_command("LogHours", function()
	local file = os.getenv("NVIM_WORKHOURS_FILE")
	if file and file ~= "" then
		vim.cmd.edit(file)
	else
		vim.notify("NVIM_WORKHOURS_FILE is not set", vim.log.levels.ERROR)
	end
end, { desc = "Open work hours CSV file" })

-- Daily notes
require("daily-notes").setup {}
vim.keymap.set('n', '<leader>nn', ":DailyNote<CR>", { desc = "New daily Note" })
vim.keymap.set('n', '<leader>sn', function()
	require('telescope.builtin').find_files({
		cwd = vim.fn.expand("~/daily-notes"),
		prompt_title = "Daily Notes",
	})
end, { desc = "Search Daily Notes" })

-- venn.nvim: enable or disable keymappings
function _G.Toggle_venn()
	local venn_enabled = vim.inspect(vim.b.venn_enabled)
	if venn_enabled == "nil" then
		vim.b.venn_enabled = true
		vim.cmd [[setlocal ve=all]]
		-- draw a line on HJKL keystokes
		vim.api.nvim_buf_set_keymap(0, "n", "J", "<C-v>j:VBox<CR>", { noremap = true })
		vim.api.nvim_buf_set_keymap(0, "n", "K", "<C-v>k:VBox<CR>", { noremap = true })
		vim.api.nvim_buf_set_keymap(0, "n", "L", "<C-v>l:VBox<CR>", { noremap = true })
		vim.api.nvim_buf_set_keymap(0, "n", "H", "<C-v>h:VBox<CR>", { noremap = true })
		-- draw a box by pressing "f" with visual selection
		vim.api.nvim_buf_set_keymap(0, "v", "f", ":VBox<CR>", { noremap = true })
	else
		vim.cmd [[setlocal ve=]]
		vim.api.nvim_buf_del_keymap(0, "n", "J")
		vim.api.nvim_buf_del_keymap(0, "n", "K")
		vim.api.nvim_buf_del_keymap(0, "n", "L")
		vim.api.nvim_buf_del_keymap(0, "n", "H")
		vim.api.nvim_buf_del_keymap(0, "v", "f")
		vim.b.venn_enabled = nil
	end
end

-- toggle keymappings for venn using <leader>vn
vim.keymap.set('n', '<leader>vn', Toggle_venn, { desc = "Toggle Venn diagram mode" })
