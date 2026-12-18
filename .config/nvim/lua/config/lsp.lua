local servers = {
	"clangd",
	"lua_ls",
}

vim.api.nvim_create_autocmd('FileType', {
	pattern = 'llvm',
	callback = function(args)
		vim.lsp.start({
			name = 'llvm_ir_lsp',
			cmd = { 'llvm-ir-lsp' }, -- change this path if you have a different installation location
			root_dir = vim.fs.root(args.buf, { '.git' }) or vim.fn.getcwd(),
			filetypes = { 'llvm' },
		})
	end,
})

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('my.lsp', {}),
	callback = function(ev)
		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if client:supports_method('textDocument/completion') then vim.lsp.completion.enable(true, client.id, ev.buf,
				{ autotrigger = true }) end
		if not client:supports_method('textDocument/willSaveWaitUntil')
			and client:supports_method('textDocument/formatting') then
			vim.api.nvim_create_autocmd('BufWritePre', {
				group = vim.api.nvim_create_augroup('my.lsp', { clear = false }),
				buffer = ev.buf,
				callback = function() vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 }) end,
			})
		end
	end,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
if capabilities.workspace then
	capabilities.workspace.didChangeWatchedFiles = nil
end
vim.lsp.config(
	'*',
	{
		capabilities = capabilities
	}
)

vim.lsp.enable(servers)
