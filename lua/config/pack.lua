-- Plugin installation. Setup happens in lua/plugins/.

-- Must be registered before vim.pack.add() to catch its events.
vim.api.nvim_create_autocmd('PackChanged', {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'nvim-treesitter' and kind == 'update' then
			if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
			vim.cmd('TSUpdate')
		end
	end
})

vim.pack.add({
	-- Shared libraries
	{ src = "https://github.com/nvim-lua/plenary.nvim.git" },
	{ src = "https://github.com/MunifTanjim/nui.nvim.git" },
	{ src = "https://github.com/nvim-neotest/nvim-nio.git" },
	{ src = "https://github.com/kkharji/sqlite.lua" },
	{ src = "https://github.com/rktjmp/lush.nvim.git" },

	-- Colorschemes
	{ src = "https://github.com/zenbones-theme/zenbones.nvim.git" },
	{ src = "https://github.com/mellow-theme/mellow.nvim.git" },
	{ src = "https://github.com/vague-theme/vague.nvim.git" },
	{ src = "https://github.com/folke/tokyonight.nvim.git" },
	{ src = "https://github.com/EdenEast/nightfox.nvim.git" },
	{ src = "https://github.com/rebelot/kanagawa.nvim.git" },

	-- UI
	{ src = "https://github.com/echasnovski/mini.icons.git" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim.git" },
	{ src = "https://github.com/b0o/incline.nvim.git" },
	{ src = "https://github.com/folke/snacks.nvim.git" },
	{ src = "https://github.com/j-hui/fidget.nvim.git" },
	{ src = "https://github.com/folke/which-key.nvim.git" },
	{ src = "https://github.com/lukas-reineke/indent-blankline.nvim.git" },
	{ src = "https://github.com/marcussimonsen/let-it-snow.nvim.git" },

	-- Editing
	{ src = "https://github.com/tpope/vim-sleuth.git" },
	{ src = "https://github.com/tpope/vim-surround.git" },
	{ src = "https://github.com/jbyuki/venn.nvim.git" },

	-- Syntax, completion and LSP
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter.git" },
	{ src = "https://github.com/fei6409/log-highlight.nvim.git" },
	-- blink must track main: release tags are still v1, which lacks the build() used in plugins/completion.lua
	{ src = "https://github.com/Saghen/blink.lib.git" },
	{ src = "https://github.com/Saghen/blink.cmp.git" },
	{ src = "https://github.com/archie-judd/blink-cmp-words.git" },
	{ src = "https://github.com/neovim/nvim-lspconfig.git" },
	{ src = "https://github.com/mason-org/mason.nvim.git" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim.git" },
	{ src = "https://github.com/folke/lazydev.nvim.git" },
	{ src = "https://github.com/barreiroleo/callgraph.nvim.git" },

	-- Diagnostics
	{ src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim.git" },
	{ src = "https://github.com/folke/trouble.nvim.git" },

	-- Search
	{ src = "https://github.com/nvim-telescope/telescope.nvim.git" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim.git" },
	{ src = "https://github.com/archie-judd/telescope-words.nvim.git" },
	{ src = "https://github.com/AckslD/nvim-neoclip.lua.git" },
	{ src = "https://github.com/folke/todo-comments.nvim.git" },

	-- Files and terminal
	{ src = "https://github.com/stevearc/oil.nvim.git" },
	{ src = "https://github.com/Sang-it/fluoride.git" },
	{ src = "https://github.com/akinsho/toggleterm.nvim.git" },

	-- Git
	{ src = "https://github.com/lewis6991/gitsigns.nvim.git" },
	{ src = "https://github.com/tpope/vim-fugitive.git" },
	{ src = "https://github.com/rbong/vim-flog.git" },
	{ src = "https://github.com/esmuellert/codediff.nvim.git" },
	{ src = "https://github.com/CoreyKaylor/diffbandit.nvim.git" },

	-- Debugging and coverage
	{ src = "https://github.com/mfussenegger/nvim-dap.git" },
	{ src = "https://github.com/rcarriga/nvim-dap-ui.git" },
	{ src = "https://github.com/theHamsta/nvim-dap-virtual-text.git" },
	{ src = "https://github.com/jay-babu/mason-nvim-dap.nvim.git" },
	{ src = "https://github.com/mr-u0b0dy/crazy-coverage.nvim.git" },

	-- AI
	{ src = "https://github.com/folke/sidekick.nvim.git" },
	{ src = "https://github.com/olimorris/codecompanion.nvim.git" },
	{ src = "https://github.com/ravitemer/codecompanion-history.nvim.git" },

	-- Containers
	{ src = "https://github.com/emrearmagan/dockyard.nvim.git" },
	{ src = "https://github.com/erichlf/devcontainer-cli.nvim.git" },

	-- Writing and notes
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim.git" },
	{ src = "https://github.com/chomosuke/typst-preview.nvim.git" },
	{ src = "https://github.com/lervag/vimtex.git" },
	{ src = "https://github.com/hat0uma/csvview.nvim.git" },
	{ src = "https://github.com/fdavies93/daily-notes.nvim.git" },
})

vim.keymap.set('n', '<leader>U', function()
	vim.pack.update()
end, { desc = 'Update pack (:w to apply)' })

vim.api.nvim_create_user_command("PackClean", function()
	local inactive = vim.iter(vim.pack.get())
		:filter(function(p) return not p.active end)
		:map(function(p) return p.spec.name end)
		:totable()
	vim.pack.del(inactive)
end, { desc = "Remove plugins no longer in vim.pack.add" })
