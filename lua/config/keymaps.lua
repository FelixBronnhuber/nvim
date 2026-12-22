-- General keymaps. Plugin keymaps live next to the plugin's setup.

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('n', '<leader>', '<Nop>', { silent = true, noremap = true, desc = 'Disable bare <leader>' })
vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = 'Save current buffer' })
vim.keymap.set('n', '<leader>W', ':wa<CR>:qa<CR>', { desc = 'Save all and quit' })
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format, { desc = 'Format buffer with LSP' })
vim.keymap.set('n', '<leader>x', ':bd<CR>', { desc = 'Close current buffer' })
vim.keymap.set('n', '<leader>y', '"+yy', { silent = true, noremap = true, desc = 'Yank line to clipboard' })
vim.keymap.set('v', '<leader>y', '"+y', { silent = true, noremap = true, desc = 'Yank selection to clipboard' })
vim.keymap.set('n', '<leader>Y', function()
	vim.cmd('normal! ggVG"+y')
	vim.notify('Yanked buffer to clipboard', vim.log.levels.INFO)
end, { desc = 'Yank entire buffer to clipboard' })

vim.keymap.set({ 'n', 'v' }, 'H', '_', { silent = true, noremap = true })
vim.keymap.set({ 'n', 'v' }, 'L', '$', { silent = true, noremap = true })

vim.keymap.set('n', '<F5>', '<cmd>mksession! Session.vim<CR>',
	{ silent = true, desc = "Saves the current session" })
vim.keymap.set('n', '<F6>', '<cmd>source Session.vim<CR>',
	{ silent = true, desc = "Loads the saved session" })

-- Umlaute:
local chars = { a = 'ä', A = 'Ä', o = 'ö', O = 'Ö', u = 'ü', U = 'Ü', s = 'ß' }
for key, val in pairs(chars) do
	vim.keymap.set('i', '<M-' .. key .. '>', val, { noremap = true, silent = true })
end
