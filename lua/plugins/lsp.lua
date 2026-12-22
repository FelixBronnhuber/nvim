local servers = {
	"lua_ls", "rust_analyzer", "clangd", "pyright", "tinymist",
}

require("mason").setup {}
require("mason-lspconfig").setup {
	ensure_installed = servers,
	automatic_installation = true,
	automatic_enable = { exclude = servers },
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = "lua",
	once = true,
	callback = function()
		require("lazydev").setup({
			library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } },
			integrations = { lspconfig = true, cmp = true },
		})
	end,
})

local capabilities = require('blink.cmp').get_lsp_capabilities()
vim.lsp.config('*', { capabilities = capabilities })

vim.lsp.config('lua_ls', {
	on_init = function(client)
		if client.workspace_folders then
			local path = client.workspace_folders[1].name
			if path ~= vim.fn.stdpath('config')
				and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
			then
				return
			end
		end
		client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua or {}, {
			runtime = { version = 'LuaJIT' },
			workspace = {
				checkThirdParty = false,
				library = { vim.env.VIMRUNTIME },
			},
		})
	end,
})

vim.lsp.enable(servers)

-- Trigger FileType for loaded buffers to ensure LSP attaches immediately
vim.schedule(function()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype ~= "" then
			vim.api.nvim_exec_autocmds("FileType", { buffer = buf })
		end
	end
end)

local builtin = require('telescope.builtin')
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		local map = function(lhs, rhs, desc)
			vim.keymap.set('n', lhs, rhs, { buffer = args.buf, desc = desc })
		end
		map('grd', builtin.lsp_definitions, 'Telescope LSP definitions')
		map('grr', builtin.lsp_references, 'Telescope LSP references')
		map('gri', builtin.lsp_implementations, 'Telescope LSP implementations')
		map('grD', vim.lsp.buf.declaration, 'Telescope LSP declaration')
		map('gro', builtin.lsp_document_symbols, 'Telescope LSP document symbols')
		map('grt', builtin.lsp_type_definitions, 'Telescope LSP type definitions')
	end
})

local callgraph = require("callgraph")
callgraph.setup {}
vim.keymap.set("n", "<leader>cgi", function() callgraph.run { direction = "in" } end, { desc = "Callgraph Incoming" })
vim.keymap.set("n", "<leader>cgo", function() callgraph.run { direction = "out" } end, { desc = "Callgraph Outgoing" })
vim.keymap.set("n", "<leader>cgm", function() callgraph.run { direction = "mix" } end, { desc = "Callgraph Mix" })
