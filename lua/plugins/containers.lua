require("dockyard").setup {}
vim.keymap.set('n', '<leader>dy', ":DockyardFloat<CR>", { desc = "Open Dock-Yard" })

require("devcontainer-cli").setup({
	-- only the most useful options shown; see full config below
	interactive = false,
	toplevel = true,
	remove_existing_container = true,
	-- dotfiles_repository = "https://github.com/erichlf/dotfiles.git",
	-- dotfiles_branch = "devcontainer-cli",devcontainercli
	-- dotfiles_targetPath = "~/dotfiles",
	-- dotfiles_installCommand = "install.sh",
	shell = "bash",
	nvim_binary = "nvim",
	log_level = "info",
	console_level = "info",
})
