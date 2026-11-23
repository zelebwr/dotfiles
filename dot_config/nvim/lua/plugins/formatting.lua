return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "v" },
				desc = "[C]ode [F]ormat",
			},
			{
				"<leader>uf",
				function()
					vim.b.disable_autoformat = not vim.b.disable_autoformat
					local state = vim.b.disable_autoformat and "disabled" or "enabled"
					vim.notify("Buffer format-on-save " .. state, vim.log.levels.INFO)
				end,
				desc = "Toggle Buffer [F]ormat-on-save",
			},
			{
				"<leader>uF",
				function()
					vim.g.disable_autoformat = not vim.g.disable_autoformat
					local state = vim.g.disable_autoformat and "disabled" or "enabled"
					vim.notify("Global format-on-save " .. state, vim.log.levels.INFO)
				end,
				desc = "Toggle Global [F]ormat-on-save",
			},
		},
		opts = {
			formatters_by_ft = {
				javascript = { "prettierd" },
				javascriptreact = { "prettierd" },
				typescript = { "prettierd" },
				typescriptreact = { "prettierd" },
				html = { "prettierd" },
				css = { "prettierd" },
				scss = { "prettierd" },
				json = { "prettierd" },
				jsonc = { "prettierd" },
				yaml = { "prettierd" },
				markdown = { "prettierd" },
				python = { "ruff_organize_imports", "ruff_format" },
				go = { "goimports", "gofumpt" },
				rust = { "rustfmt", lsp_format = "fallback" },
				lua = { "stylua" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				php = { "pint", "php_cs_fixer", stop_after_first = true },
				sql = { "sqlfluff" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = function(bufnr)
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return {
					timeout_ms = 1000,
					lsp_format = "fallback",
				}
			end,
		},
	},
}
