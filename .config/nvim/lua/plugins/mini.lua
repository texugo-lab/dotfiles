vim.pack.add({
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/nvim-mini/mini.statuscolumn",
})

require("mini.icons").setup()
require("mini.snippets").setup()
require("mini.completion").setup({
	delay = { completion = 0, info = 0, signature = 0 },
	window = {
		info = { height = 25, width = 80, border = nil },
		signature = { height = 25, width = 80, border = nil },
	},

	lsp_completion = {
		source_func = 'omnifunc',

		auto_setup = true,

		process_items = nil,

		snippet_insert = nil,
	},

	fallback_action = '<C-n>',

	mappings = {
		force_twostep = '<C-Space>',
		force_fallback = '<A-Space>',

		scroll_down = '<C-f>',
		scroll_up = '<C-b>',
	},
})
require("mini.cmdline").setup({
	autocorrect = {
		enable = false,

		func = nil,
	},
})
require("mini.colors").setup()
require("mini.bracketed").setup()
require("mini.surround").setup()
require("mini.statuscolumn").setup({
	dim_inactive = true,
})
vim.cmd('hi MiniStatuscolumnDim guibg=nil')
require("mini.pairs").setup({
	modes = { insert = true, command = false, terminal = false },
	mappings = {
		['('] = { action = 'open', pair = '()', neigh_pattern = '^[^\\]' },
		['['] = { action = 'open', pair = '[]', neigh_pattern = '^[^\\]' },
		['{'] = { action = 'open', pair = '{}', neigh_pattern = '^[^\\]' },
		['<'] = { action = 'open', pair = '<>', neigh_pattern = '^%a[^\\]' },

		[')'] = { action = 'close', pair = '()', neigh_pattern = '^[^\\]' },
		[']'] = { action = 'close', pair = '[]', neigh_pattern = '^[^\\]' },
		['}'] = { action = 'close', pair = '{}', neigh_pattern = '^[^\\]' },
		['>'] = { action = 'close', pair = '<>', neigh_pattern = '^[^\\]' },

		['"'] = { action = 'closeopen', pair = '""', neigh_pattern = '^[^\\]', register = { cr = false } },
		["'"] = { action = 'closeopen', pair = "''", neigh_pattern = '^[^%a\\]', register = { cr = false } },
	},
})
