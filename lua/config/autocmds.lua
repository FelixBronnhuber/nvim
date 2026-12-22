vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})

local grp = vim.api.nvim_create_augroup("SyncRegisters", { clear = true })

vim.api.nvim_create_autocmd("FocusLost", {
	group = grp,
	callback = function()
		vim.cmd("wshada")
	end,
})

vim.api.nvim_create_autocmd("FocusGained", {
	group = grp,
	callback = function()
		vim.cmd("rshada")
	end,
})
