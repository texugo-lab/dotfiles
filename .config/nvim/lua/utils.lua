local M = {}

function M.info(msg, opts)
	vim.notify(msg, vim.log.levels.INFO, opts)
end

function M.warn(msg, opts)
	vim.notify(msg, vim.log.levels.WARN, opts)
end

function M.error(msg, opts)
	vim.notify(msg, vim.log.levels.ERROR, opts)
end

function M.clean_empty_bufs()
	for _, buf in pairs(vim.api.nvim_list_bufs()) do
		if
			vim.api.nvim_buf_get_name(buf) == ""
			and not vim.api.nvim_get_option_value("modified", { buf = buf })
			and vim.api.nvim_buf_is_loaded(buf)
		then
			vim.api.nvim_buf_delete(buf, {})
		end
	end
end

function M.num_to_bool(num)
	if num == 1 then
		return true
	end
	return false
end

return M
