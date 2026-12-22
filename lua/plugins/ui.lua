local icons = require('config.icons')

-- Icons come first: incline, lualine, telescope and oil use the devicons mock.
require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('lualine').setup {
	options = {
		section_separators = '', component_separators = '│',
	},
}

local helpers = require 'incline.helpers'
local devicons = require 'nvim-web-devicons'
require('incline').setup {
	window = {
		padding = 0,
		margin = { horizontal = 0 },
	},
	render = function(props)
		-- local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ':t')
		local fullpath = vim.api.nvim_buf_get_name(props.buf)
		local root = vim.b[props.buf].incline_root
		if not root then
			root = vim.fs.root(props.buf, { '.git', 'pyproject.toml', 'package.json' }) or vim.fn.getcwd()
			vim.b[props.buf].incline_root = root
		end
		local filename = vim.fn.fnamemodify(fullpath, ':~:.')
		if fullpath:find('^' .. vim.pesc(root) .. '/') then
			filename = fullpath:sub(#root + 2) -- strip "<root>/"
		end
		if filename == '' then
			filename = '[No Name]'
		end
		local ft_icon, ft_color = devicons.get_icon_color(filename)
		local modified = vim.bo[props.buf].modified
		return {
			ft_icon and { ' ', ft_icon, ' ', guibg = ft_color, guifg = helpers.contrast_color(ft_color) } or
			'',
			' ',
			{ filename, gui = modified and 'bold,italic' or 'bold' },
			' ',
			-- guibg = '#44406e',
		}
	end,
}

local snacks = require("snacks")
snacks.setup {
	scroll = { enabled = false },
	zen = {
		toggles = {
			dim = false,
			git_signs = false,
			diagnostics = false,
		},
		enabled = true,
	},
	indent = {
		enabled = true,
		indent = {
			char = "┊",
		},
		scope = {
			char = "┊",
			only_current = true
		},
		chunk = {
			enabled = true,
			only_current = false,
			priority = 200,
			char = { arrow = "┤" },
		},
		animate = { enabled = false },
	},
}
vim.keymap.set('n', '<leader>z', function() snacks.zen() end, { desc = 'Snacks Zen' })

require("fidget").setup {
	notification = {
		configs = {
			default = vim.tbl_extend("force", require("fidget.notification").default_config, {
				icon = icons.NOTIFICATION,
				debug_annote = icons.DEBUG,
				error_annote = icons.ERROR,
				info_annote = icons.INFO,
				warn_annote = icons.WARN,
			}),
		},
		override_vim_notify = true,
		window = { winblend = 0, border = "single" },
	},
	progress = { display = { done_icon = icons.checkmark } },
}

vim.keymap.set('n', '<leader>M', ':Fidget history<CR>', { desc = 'Show fidget message history' })

require("which-key").setup {
	delay = 800,
	win = { border = "single" }
}
