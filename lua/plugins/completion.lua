local blink = require('blink.cmp')
blink.setup {
	sources = {
		default = { 'lsp', 'path' },
		per_filetype = {
			markdown = { inherit_defaults = true, "dictionary" },
			text = { inherit_defaults = true, "dictionary" },
			typst = { inherit_defaults = true, "dictionary" },
			latex = { inherit_defaults = true, "dictionary" },
			lua = { inherit_defaults = true, 'lazydev' },
		},
		providers = {
			lazydev = {
				name = "LazyDev",
				module = "lazydev.integrations.blink",
				score_offset = 100,
			},
			thesaurus = {
				name = "blink-cmp-words",
				module = "blink-cmp-words.thesaurus",
			},
			dictionary = {
				name = "blink-cmp-words",
				module = "blink-cmp-words.dictionary",
				score_offset = -100,
			},
		},
	},
	completion = {
		menu = { draw = { treesitter = { "lsp" } }, },
		documentation = { auto_show = true, treesitter_highlighting = true, },
	},
	signature = { enabled = true, },
	fuzzy = { implementation = "prefer_rust" },
}

-- After a blink update the native lib must be recompiled, which takes minutes. Do it in the
-- background: the Lua matcher is used until then. blink itself notifies about success or failure.
if not blink.library_available() then
	blink.build():schedule():map(function()
		require('blink.cmp.fuzzy').set_implementation('rust')
	end)
end
