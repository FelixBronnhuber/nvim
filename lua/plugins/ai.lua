-- CodeCompanion is loaded lazily on first use to keep startup fast.
local codecompanion_loaded = false
local function load_codecompanion()
	if codecompanion_loaded then
		return
	end
	codecompanion_loaded = true
	require("codecompanion").setup {
		extensions = { history = { enabled = true } },
		display = {
			chat = {
				intro_message = "Blechdepp Chat",
				adapter = "cursor-cli",
			},
		},
	}
end

vim.keymap.set('n', '<leader>co', function()
	load_codecompanion()
	vim.cmd('CodeCompanionChat')
end, { noremap = true, desc = 'CodeCompanionChat Open' })
vim.keymap.set('n', '<leader>ch', function()
	load_codecompanion()
	vim.cmd('CodeCompanionHistory')
end, { noremap = true, desc = 'CodeCompanion History' })

-- Sidekick is loaded lazily on first use to keep startup fast.
local sidekick_loaded = false
vim.keymap.set({ 'n', 't' }, '<A-c>', function()
	if not sidekick_loaded then
		sidekick_loaded = true
		require("sidekick").setup {
			nes = { enabled = false },
			cli = { win = { layout = "right" } },
		}
	end
	require('sidekick.cli').toggle()
	vim.cmd('stopinsert')
end, { noremap = true, desc = 'Toggle Sidekick (Agent)' })
