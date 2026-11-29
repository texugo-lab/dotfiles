vim.pack.add({ "https://github.com/prichrd/netrw.nvim", "https://github.com/nvim-tree/nvim-web-devicons" })

local utils = require("utils")

vim.g.netrw_banner = 0
vim.g.netrw_altv = 1
vim.g.netrw_browse_split = 4
vim.g.netrw_liststyle = 4
vim.g.netrw_winsize = 14
vim.g.netrw_chgwin = 1

_G.toggle_netrw = function(use_local, cmd)
	utils.clean_empty_bufs()
	local flag = false
	for _, buf in pairs(vim.api.nvim_list_bufs()) do
		local e, v = pcall(function()
			return vim.api.nvim_buf_get_var(buf, "current_syntax")
		end)
		if
			(e and v == "netrwlist")
			and not vim.api.nvim_get_option_value("modified", { buf = buf })
			and vim.api.nvim_buf_is_loaded(buf)
		then
			flag = true
			vim.api.nvim_buf_delete(buf, {})
		end
	end

	if not flag then
		if use_local then
			vim.cmd(":" .. cmd .. " %:p:h")
		else
			vim.cmd(":" .. cmd)
		end
	end
end

require("netrw").setup({
	use_devicons = true,
})

vim.api.nvim_create_autocmd({ "BufEnter" }, {
	pattern = "*/*",
	callback = function()
		if utils.num_to_bool(vim.fn.isdirectory(vim.fn.expand("%:p"))) then
			vim.cmd(":bd")
			toggle_netrw(false, "Lexplore")

			vim.schedule(function()
				vim.fn["netrw#Call"]("NetrwRefresh", 1, vim.fn.getcwd())
			end)
		end
	end,
	once = true,
})

-- Autoclose Netrw
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWinEnter' }, {
	callback = function()
		for _, buf in pairs(vim.api.nvim_list_bufs()) do
			local e, v = pcall(function()
				return vim.api.nvim_buf_get_var(buf, "current_syntax")
			end)
			if (e and v == "netrwlist") and not vim.api.nvim_get_option_value("modified", { buf = buf })
				and vim.fn.isdirectory(vim.api.nvim_buf_get_name(buf)) and vim.api.nvim_buf_is_loaded(buf)
				and not (buf == vim.api.nvim_get_current_buf())
			then
				vim.api.nvim_buf_delete(buf, {})
			end
		end
	end
})
