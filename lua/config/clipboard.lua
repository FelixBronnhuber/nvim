-- Clipboard providers for WSL and SSH sessions.

if vim.fn.has("wsl") == 1 then
	local paste = {
		"powershell.exe",
		"-NoLogo",
		"-NoProfile",
		"-Command",
		'[Console]::Out.Write($(Get-Clipboard -Raw).ToString().Replace("`r", ""))',
	}

	vim.g.clipboard = {
		name = "WslClipboard",
		copy = {
			["+"] = "clip.exe",
			["*"] = "clip.exe",
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
		cache_enabled = 0,
	}
elseif vim.env.SSH_TTY then
	-- Most terminals refuse OSC 52 reads, so paste from the unnamed register instead
	local osc52 = require("vim.ui.clipboard.osc52")
	local function paste()
		return { vim.split(vim.fn.getreg('"'), "\n"), vim.fn.getregtype('"') }
	end

	vim.g.clipboard = {
		name = "OSC 52",
		copy = {
			["+"] = osc52.copy("+"),
			["*"] = osc52.copy("*"),
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
	}
end
