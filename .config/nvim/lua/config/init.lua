require('config.keymap')
require('config.lsp')
vim.cmd('colorscheme catppuccin-macchiato')

vim.o.relativenumber = true
vim.o.number = true

vim.o.fillchars = 'eob: ,fold: ,foldopen:,foldsep: ,foldinner: ,foldclose:'
vim.o.foldlevel = 99

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = false

vim.o.wrap = false

vim.o.scrolloff = 10
vim.o.sidescrolloff = 8

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.incsearch = true

vim.o.matchtime = 2

vim.o.autocomplete = true
vim.opt.complete:append('o')
vim.opt.completeopt = { 'menuone', 'noselect' }
vim.o.pumheight = 5
vim.o.pumblend = 10
vim.o.pumborder = 'rounded'

vim.opt.whichwrap:append("<>[]hl")

vim.o.clipboard = "unnamedplus"
vim.o.cursorline = true
vim.o.cursorlineopt = "both"

vim.o.backup = false
vim.o.writebackup = false
vim.o.swapfile = false
vim.o.undofile = true
vim.o.undodir = vim.fn.expand('~/.config/nvim/undodir')
if vim.fn.isdirectory(vim.o.undodir) == 0 then
	vim.fn.mkdir(vim.o.undodir, "p")
end

vim.o.autoread = true

vim.opt.showtabline = 1

local lualine = require('plugins.lualine')
lualine.setup({
	colors = {
		transparent = true,
		n = lualine.getColorByName('Function', false),
		t = lualine.getColorByName('Function', false),
		i = lualine.getColorByName('String', false),
		R = lualine.getColorByName('String', false),
		c = lualine.getColorByName('Boolean', false),
		v = lualine.getColorByName('Keyword', false),
		V = lualine.getColorByName('Keyword', false),
		[''] = lualine.getColorByName('Keyword', false),
		bg = lualine.getColorByName('Normal', true),
		dim = lualine.getColorByName('LineNr', false),
		default = lualine.getColorByName('@text', false),
	}
})

vim.cmd('hi Normal guibg=none ctermbg=none')
vim.cmd('hi NormalNC guibg=none ctermbg=none')
vim.cmd('hi Cursor guibg=#c6a0f6')

local augroup = vim.api.nvim_create_augroup("UserConfig", {})
vim.api.nvim_create_autocmd("BufReadPost", {
	group = augroup,
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		local line = mark[1]
		local ft = vim.bo.filetype
		if line > 0 and line <= lcount
			and vim.fn.index({ "commit", "gitrebase", "xxd" }, ft) == -1
			and not vim.o.diff then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar" })
