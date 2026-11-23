return {
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		keys = {
			{
				"<leader>cl",
				function()
					local lint = require("lint")
					local linters = lint.linters_by_ft[vim.bo.filetype] or {}
					if #linters == 0 then
						vim.notify("No linter configured for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
						return
					end
					lint.try_lint()
					vim.notify("Running linter: " .. table.concat(linters, ", "), vim.log.levels.INFO)
				end,
				desc = "[C]ode [L]int",
			},
		},
		config = function()
			local lint = require("lint")

			lint.linters_by_ft = {
				-- Web
				javascript = { "eslint_d" },
				javascriptreact = { "eslint_d" },
				typescript = { "eslint_d" },
				typescriptreact = { "eslint_d" },
				-- Systems & Backend
				go = { "golangcilint" },
				c = { "clangtidy" },
				cpp = { "clangtidy" },
				php = { "phpstan" },
				-- Database, DevOps & Shell
				sql = { "sqlfluff" },
				dockerfile = { "hadolint" },
				yaml = { "yamllint" },
				sh = { "shellcheck" },
				bash = { "shellcheck" },
			}
		end,
	},
}
