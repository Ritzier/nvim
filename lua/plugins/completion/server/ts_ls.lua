return function(opts)
	vim.lsp.config("ts_ls", {
		capabilities = opts.capabilities,
		on_attach = opts.on_attach,
		settings = {
			typescript = {
				inlayHints = {
					includeInlayVariableTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayParameterNameHints = "all",
					includeInlayParameterTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
				},
			},
		},
	})
end
