vim.pack.add({
	"https://github.com/christoomey/vim-tmux-navigator",
	"https://github.com/catppuccin/nvim",
	"https://github.com/nvim-treesitter/nvim-treesitter",
})

require('nvim-treesitter').setup({})
vim.api.nvim_create_autocmd('FileType', {
	pattern = { "cpp", "c", "lua" },
	callback = function() vim.treesitter.start() end
})

vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
