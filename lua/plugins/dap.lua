-- DAP stack is loaded lazily on first use (see load_dap below) to keep startup fast.
local dap, dapui
local dap_loaded = false
local function load_dap()
	if dap_loaded then
		return
	end
	dap_loaded = true

	require("mason-nvim-dap").setup {
		ensure_installed = { "codelldb", "debugpy" },
		automatic_installation = true,
	}
	dap = require("dap")

	dap.adapters.codelldb = {
		type = 'server',
		port = "${port}",
		executable = {
			-- Mason installs codelldb here:
			command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
			args = { "--port", "${port}" },
		}
	}
	dap.adapters.gdb = {
		type = "executable",
		command = "gdb",
		args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
	}
	dap.configurations.cpp = {
		{
			name = "Launch file",
			type = "codelldb",
			request = "launch",
			program = function()
				return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
			end,
			cwd = '${workspaceFolder}',
			stopOnEntry = false,
		},
		{
			name = "Attach to gdbserver",
			type = "gdb",
			request = "attach",
			target = function()
				local uri = vim.fn.input("gdbserver [host:]port: ", "1234")
				if uri == "" then
					return dap.ABORT
				end
				if uri:find(":", 1, true) then
					return uri
				end
				return "localhost:" .. uri
			end,
			program = function()
				return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
			end,
			cwd = "${workspaceFolder}",
		},
	}
	dap.configurations.c = dap.configurations.cpp
	dap.configurations.rust = dap.configurations.cpp

	require("nvim-dap-virtual-text").setup {}

	dapui = require('dapui')
	dapui.setup()

	local dap_keymaps = {
		{ 'n', '<Up>',      dap.step_out,      'DAP Step Out' },
		{ 'n', '<Down>',    dap.step_into,     'DAP Step Into' },
		{ 'n', '<Left>',    dap.continue,      'DAP Continue' },
		{ 'n', '<Right>',   dap.step_over,     'DAP Step Over' },
		{ 'n', '<S-Right>', dap.run_to_cursor, 'DAP Run to Cursor' },
	}
	local function set_dap_keymaps()
		for _, map in ipairs(dap_keymaps) do
			vim.keymap.set(map[1], map[2], map[3], { desc = map[4] })
		end
	end
	local function unset_dap_keymaps()
		for _, map in ipairs(dap_keymaps) do
			pcall(vim.keymap.del, map[1], map[2])
		end
	end
	dap.listeners.after.event_initialized["dap_keymaps"] = set_dap_keymaps
	dap.listeners.after.event_terminated["dap_keymaps"] = unset_dap_keymaps
	dap.listeners.after.event_exited["dap_keymaps"] = unset_dap_keymaps
end

vim.keymap.set('n', '<A-d>', function()
	load_dap()
	dapui.toggle()
end, { desc = "Toggle Debug UI" })
vim.keymap.set('n', '<leader>dr', function()
	load_dap()
	dap.toggle_breakpoint()
	dapui.toggle()
	dap.continue()
end, { desc = "Debug run to current line" })

vim.keymap.set('n', '<leader>db', function()
	load_dap()
	dap.toggle_breakpoint()
end, { desc = "Toggle Breakpoint" })

vim.keymap.set('n', '<leader>ds', function()
	load_dap()
	dap.continue()
end, { desc = "DAP Start" })

vim.keymap.set('n', '<leader>dR', function()
	load_dap()
	dap.restart()
end, { desc = "DAP Restart" })

vim.keymap.set('n', '<leader>dq', function()
	load_dap()
	dap.terminate()
end, { desc = "DAP Quit / Stop" })

require("crazy-coverage").setup {
	coverage_dirs = {
		"target/llvm-cov-target",
		"build/coverage",
	}
}
