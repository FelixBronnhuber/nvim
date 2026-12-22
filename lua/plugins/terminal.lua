local toggleterm = require("toggleterm")
toggleterm.setup { float_opts = { border = 'single', zindex = 500 } }

local Terminal = require("toggleterm.terminal").Terminal
local floatterm = Terminal:new { direction = 'float', hidden = true }
vim.keymap.set('t', '<esc>', [[<C-\><C-n>]])
vim.keymap.set({ 'n', 't' }, '<A-i>', function()
	floatterm:toggle()
end, { desc = 'Toggle floating terminal' })

local file_dir_term
vim.keymap.set({ 'n', 't' }, '<A-I>', function()
	if file_dir_term and file_dir_term:is_open() then
		file_dir_term:close()
		return
	end

	local dir
	if vim.bo.filetype == 'oil' then
		dir = require('oil').get_current_dir()
	elseif vim.bo.buftype == '' and vim.api.nvim_buf_get_name(0) ~= '' then
		dir = vim.fn.expand('%:p:h')
	end
	dir = dir or vim.fn.getcwd()

	if not file_dir_term then
		file_dir_term = Terminal:new { direction = 'float', hidden = true, dir = dir }
		file_dir_term:open()
	else
		file_dir_term:open()
		file_dir_term:change_dir(dir)
	end
end, { desc = "Toggle floating terminal in current file's directory" })

local btop_term
vim.keymap.set({ "n", "t" }, "<A-p>", function()
	if not btop_term then
		btop_term = Terminal:new({
			direction = "float", cmd = "btop", hidden = true, close_on_exit = true,
		})
		btop_term:open()
		return
	end

	if btop_term:is_open() then
		btop_term:shutdown()
		btop_term = nil
	else
		btop_term:open()
	end
end, { desc = "Toggle floating btop-terminal" })
