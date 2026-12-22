vim.cmd.colorscheme("zenbones")

vim.keymap.set("n", "<leader>th", function()
	require("telescope.builtin").colorscheme({
		enable_preview = true,
		ignore_builtins = true
	})
end, { desc = "Switch theme with live preview" })
