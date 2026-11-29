return function(opts)
	vim.lsp.config("jsonls", {
		capabilities = opts.capabilities,

		on_attach = function(client, _)
			if vim.fn.expand("%:t") == "tsconfig.json" then
				client.server_capabilities.documentFormattingProvider = false
			end
		end,
	})
end
