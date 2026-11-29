vim.pack.add({
	"https://github.com/folke/which-key.nvim",
	"https://github.com/sphamba/smear-cursor.nvim",
	"https://github.com/folke/snacks.nvim",
})

local wk = require("which-key")
wk.setup({
	preset = "modern",
	icons = {
		breadcrumb = "",
		separator = "",
		group = "+",
		ellipsis = "…",
		keys = {
			Up = " ",
			Down = " ",
			Left = " ",
			Right = " ",
			C = "^",
			M = "󰘵 ",
			D = "󰘳 ",
			S = "󰘶 ",
			CR = "󰌑 ",
			Esc = "󱊷 ",
			ScrollWheelDown = "󱕐 ",
			ScrollWheelUp = "󱕑 ",
			NL = "󰌑 ",
			BS = "󰁮 ",
			Space = "󱁐 ",
			Tab = "󰌒 ",
			F1 = "󱊫",
			F2 = "󱊬",
			F3 = "󱊭",
			F4 = "󱊮",
			F5 = "󱊯",
			F6 = "󱊰",
			F7 = "󱊱",
			F8 = "󱊲",
			F9 = "󱊳",
			F10 = "󱊴",
			F11 = "󱊵",
			F12 = "󱊶",
		},
	},
	sort = { "mod", "alphanum", "order", "group", "local", },
	layout = {
		spacing = 0,
	},
	win = {
		no_overlap = true,
		width = { min = 4, max = 45 },
		height = { min = 4, max = 45 },
		col = math.huge,
		row = math.huge,
		padding = { 1, 2 },
		title = true,
		title_pos = "center",
		zindex = 1000,
		bo = {},
		wo = {
			winblend = 10, -- value between 0-100 0 for fully opaque and 100 for fully transparent
		},
	},
})

require("smear_cursor").setup(
	{
		cursor_color = "#c6a0f6",
		time_interval = 17,
		legacy_computing_symbols_support = false,

		stiffness = 0.7,
		trailing_stiffness = 0.4,
		damping = 0.8,
	}
)

local header = [[
┌───────────────────────────┐
│                           │
│    ███╗   ██╗██╗   ██╗    │
│    ████╗  ██║██║   ██║    │
│    ██╔██╗ ██║██║   ██║    │
│    ██║╚██╗██║╚██╗ ██╔╝    │
│    ██║ ╚████║ ╚████╔╝     │
│    ╚═╝  ╚═══╝  ╚═══╝      │
│                           │
└───────────────────────────┘]]

require('snacks').setup({
	quickfile = { enabled = true, },
	styles = {
		zoom_indicator = {
			text = [[╭────────────╮
│  zoom  󰊓   │
╰────────────╯]],
			minimal = true,
			enter = false,
			focusable = false,
			height = 3,
			row = vim.o.lines,
			col = vim.o.columns,
			backdrop = false,
		},
	},
	dashboard = {
		enabled = true,
		preset = {
			header = header,
			keys = {
				{
					desc = "┌───────────────────────────┐"
				},
				{
					desc = "│   Colorschemes           │",
					action = function()
						Snacks.picker.colorschemes()
					end
				},
				{
					desc = "│   Recent Files           │",
					action = function()
						Snacks.dashboard.pick('oldfiles')
					end
				},
				{
					desc = "│   Quit                   │",
					action = ":qa"
				},
				{
					desc = "└───────────────────────────┘",
				},
			}
		},
		sections = {
			{ section = "header", },
			{ section = "keys",   indent = 15, },
		},
	},
	notifier = {
		enabled = true,
		style = "compact",
	},
	input = {
		icon = "",
		icon_hl = "SnacksInputIcon",
		icon_pos = "left",
		prompt_pos = "title",
		win = { style = "input" },
		expand = true,
	},
	zen = {
		toggles = {
			dim = true,
			git_signs = false,
			mini_diff_signs = true,
		},
		center = true,
		show = {
			statusline = true,
			tabline = true,
		},
		win = { style = "zen" },
		zoom = {
			toggles = {},
			center = false,
			show = { statusline = true, tabline = true },
			win = {
				backdrop = false,
				width = 0,
			},
		},
	},
	indent = {
		indent = {
			priority = 1,
			enabled = false,
			char = "│",
			only_scope = true,
			only_current = true,
			hl = "SnacksIndent",
		},
		animate = {
			enabled = true,
			style = "out",
			easing = "inOutQuad",
			duration = {
				step = 20,
				total = 1000,
			},
		},
		scope = {
			enabled = true,
			priority = 200,
			char = "│",
			underline = false,
			only_current = true,
			hl = "SnacksIndentScope",
		},
		chunk = {
			enabled = true,
			only_current = true,
			priority = 200,
			hl = "SnacksIndentChunk",
			char = {
				corner_top = "╭",
				corner_bottom = "╰",
				horizontal = "─",
				vertical = "│",
				arrow = ">",
			},
		},
		filter = function(buf, win)
			return vim.g.snacks_indent ~= false and vim.b[buf].snacks_indent ~= false and vim.bo[buf].buftype == ""
		end,
	},
	scroll = {
		animate = {
			duration = { step = 10, total = 250 },
			easing = "inOutQuad",
		},
		animate_repeat = {
			delay = 100, -- delay in ms before using the repeat animation
			duration = { step = 5, total = 50 },
			easing = "inOutQuad",
		},
		filter = function(buf)
			return vim.g.snacks_scroll ~= false and vim.b[buf].snacks_scroll ~= false and
				vim.bo[buf].buftype ~= "terminal"
		end,
	},
	animate = {
		duration = 250, -- ms per step
		easing = "inOutQuad",
		fps = 120, -- frames per second. Global setting for all animations
	}
})
