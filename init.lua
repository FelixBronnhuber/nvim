-- Leader must be set before any <leader> mapping is created.
vim.g.mapleader = " " -- Leader '<space>'

-- Core
require('config.options')
require('config.clipboard')
require('config.keymaps')
require('config.autocmds')
require('config.pack')

-- Appearance
require('plugins.colorscheme')
require('plugins.ui')
require('plugins.snow')

-- Code
require('plugins.treesitter')
require('plugins.completion')
require('plugins.lsp')
require('plugins.diagnostics')
require('plugins.dap')

-- Tools
require('plugins.telescope')
require('plugins.files')
require('plugins.terminal')
require('plugins.git')
require('plugins.ai')
require('plugins.containers')
require('plugins.writing')

-- Init private work plugins:
require("work_private").setup {
	capabilities = require('blink.cmp').get_lsp_capabilities(),
}
