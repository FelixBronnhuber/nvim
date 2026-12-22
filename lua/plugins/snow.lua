-- Seasonal: let it snow from Dec 15 to Jan 5.

local date = os.date("*t")
if (date.month == 12 and date.day >= 15) or (date.month == 1 and date.day <= 5) then
	require("let-it-snow").setup { delay = 30 }
	local snow_group = vim.api.nvim_create_augroup("let_it_snow", { clear = true })
	vim.api.nvim_create_autocmd("BufWinEnter", {
		group = snow_group,
		callback = function(args)
			local snow = require("let-it-snow")
			if args.buf ~= vim.api.nvim_get_current_buf() or snow.is_running_in_buf(args.buf) then return end
			if vim.bo[args.buf].buftype ~= "" or vim.api.nvim_buf_line_count(args.buf) > 2000 then return end
			snow.let_it_snow()
		end,
	})
end
