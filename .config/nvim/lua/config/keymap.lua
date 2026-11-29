vim.g.mapleader = " "

local wk = require("which-key")
wk.add({
	{ "<Leader>fo", function() Snacks.dashboard.pick('oldfiles') end, desc = "Open recent files",                       mode = "n" },
	{ "<Leader>th", function() Snacks.picker.colorschemes() end,      desc = "Open colorscheme picker",                 mode = "n" },

	{ "<Leader>?",  function() wk.show({ global = true }) end,        desc = "Global keymaps",                          mode = "n" },

	{ "<Leader>el", function() toggle_netrw(true, "Lexplore") end,    desc = "Open current directory (Side view)",      mode = "n" },
	{ "<Leader>eL", function() toggle_netrw(false, "Lexplore") end,   desc = "Open project root directory (Side view)", mode = "n" },
	{ "<Leader>et", function() toggle_netrw(true, "Texplore") end,    desc = "Open current directory (New tab)",        mode = "n" },
	{ "<Leader>eT", function() toggle_netrw(false, "Texplore") end,   desc = "Open project root directory (New tab)",   mode = "n" },

	{ "<Leader>z",  function() Snacks.zen.zoom() end,                 desc = "Zen mode",                                mode = "n" },

	{ "<C-h>",      "<CMD>TmuxNavigateLeft<CR>" },
	{ "<C-j>",      "<CMD>TmuxNavigateDown<CR>" },
	{ "<C-k>",      "<CMD>TmuxNavigateUp<CR>" },
	{ "<C-l>",      "<CMD>TmuxNavigateRight<CR>" },
})
