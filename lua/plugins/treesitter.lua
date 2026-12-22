require("nvim-treesitter").setup({
	ensure_installed = {
		"c", "cpp", "lua",
		"vim", "vimdoc",
		"markdown", "rust", "python",
		"javascript", "java",
	},
})
