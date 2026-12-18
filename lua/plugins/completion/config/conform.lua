return function()
	local config_path = vim.fn.stdpath("config") .. "/lua/plugins/completion/conform/"

	require("conform").setup({
		formatters_by_ft = {
			cpp = { "clang_allman" },
			css = { "prettierd" },
			html = { "prettierd" },
			htmldjango = { "prettierd" },
			javascript = { "prettierd" },
			jinja = { "djlint" },
			json = { "prettier" },
			lua = { "stylua" },
			markdown = { "markdown_prettier" },
			proto = { "clang-format" },
			python = { "isort", "black" },
			rust = { "rustfmt", "leptosfmt" },
			scss = { "prettierd" },
			sh = { "beautysh" },
			sql = { "sql_formatter" },
			toml = { "taplo" },
			ts = { "prettier_4tab" },
			tsx = { "prettier_4tab" },
			typescript = { "prettier_4tab" },
			typescriptreact = { "prettier_4tab" },
			yaml = { "prettier" },
		},
		default_format_opts = {
			lsp_format = "fallback",
		},
		-- Weird when enabled, write and append `markdown` file, it wouldn't format the last status
		-- format_on_save = { timeout_ms = 500, lsp_fallback = true },
		notify_on_error = false,

		format_after_save = {
			lsp_format = "fallback",
		},

		formatters = {
			markdown_prettier = {
				command = "prettier",
				args = {
					"--tab-width=4",
					"--print-width=120",
					"--prose-wrap=always",
					"$FILENAME",
				},
			},

			clang_allman = {
				command = "clang-format",
				args = {
					"--style={BasedOnStyle: LLVM, BreakBeforeBraces: Allman, IndentWidth: 4, TabWidth: 4, UseTab: Never}",
				},
			},

			prettierd = {
				prepend_args = { "--tab-width=4" },
			},

			leptosfmt = {
				prepend_args = { "--config-file", config_path .. "leptosfmt.toml" },
			},

			taplo = {
				args = {
					"format",
					-- Config path
					"--config",
					config_path .. "taplo.toml",

					-- Write to the file
					"--stdin-filepath",
					"$FILENAME",
					"-",
				},
			},

			prettier_4tab = {
				command = "prettier",
				args = {
					"--tab-width=4",
					"$FILENAME",
				},
			},
		},
	})

	vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
end
