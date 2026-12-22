local icons = require('config.icons')

require("tiny-inline-diagnostic").setup {
	-- Square box-drawing look, matching the single borders and the snacks indent chunks
	signs = {
		left = "",
		right = "",
		diag = "■",
		arrow = "  ──┤",
		up_arrow = " │", -- gets its own row, directly above the ■
		vertical = " │",
		vertical_end = " └",
	},
}

vim.diagnostic.config({
	virtual_text = false,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = icons.ERROR,
			[vim.diagnostic.severity.WARN] = icons.WARN,
			[vim.diagnostic.severity.INFO] = icons.INFO,
			[vim.diagnostic.severity.HINT] = icons.HINT,
		},
	},
})

local function yank_diag_message(register, notify_msg)
	local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
	local diags = vim.diagnostic.get(0, { lnum = lnum })
	if #diags == 0 then
		vim.notify("No diagnostic on current line", vim.log.levels.INFO)
		return
	end
	vim.fn.setreg(register, diags[1].message)
	vim.notify(notify_msg, vim.log.levels.INFO)
end

vim.keymap.set("n", "yd", function()
	yank_diag_message('"', "Diagnostic copied")
end, { desc = "Yank diagnostic message" })

vim.keymap.set("n", "yD", function()
	yank_diag_message('+', "Diagnostic copied to clipboard")
end, { desc = "Yank diagnostic message to clipboard" })

vim.keymap.set('n', 'gK', function()
	local new_config = not vim.diagnostic.config().underline
	vim.diagnostic.config({ underline = new_config })
end, { desc = 'Toggle diagnostic underline' })

vim.keymap.set('n', ']e', function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = 'Go to next diagnostic message' })
vim.keymap.set('n', '[e', function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { desc = 'Go to previous diagnostic message' })

vim.keymap.set("n", "<leader>dt", "<cmd>TinyInlineDiag toggle<cr>", { desc = "Toggle diagnostics" })

vim.keymap.set("n", "<leader>Q", vim.diagnostic.setqflist, { desc = "Add buffer diagnostics to quickfix list" })

require("trouble").setup {}
vim.keymap.set("n", "<leader>qq", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>qx", "<cmd>Trouble qflist toggle<CR>", { desc = "Quickfix (Trouble)" })
