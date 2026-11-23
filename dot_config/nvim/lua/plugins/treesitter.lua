return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local ensure_installed = {
				-- Web & Markup
				"html",
				"css",
				"javacript",
				"typescript",
				"tsx",
				"json",
				"markdown",
				"markdown_inline",
				-- System & Backend
				"python",
				"go",
				"gomod",
				"gosum",
				"rust",
				"lua",
				"luadoc",
				"c",
				"cpp",
				"php",
				--  Database, DevOps, Shell & Neovim
				"sql",
				"dockerfile",
				"bash",
				"toml",
				"regex",
				"vim",
				"vimdoc",
				"query",
			}

			require("nvim-treesitter").setup()
			require("nvim-treesitter").install(ensure_installed)

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitterStart", { clear = true }),
				callback = function(ev)
					pcall(vim.treesitter.start, ev.buf)
				end,
			})

			-- Native Neovim 0.12 AST Incremental Selection (gnn -> <CR> -> <BS>)
			local ts_node_stacks = {}
			local updating_selection = false

			local function select_ts_node(node)
				local sr, sc, er, ec = node:range()
				if ec == 0 and er > sr then
					er = er - 1
					local line = vim.api.nvim_buf_get_lines(0, er, er + 1, false)[1] or ""
					ec = math.max(0, #line - 1)
				else
					ec = math.max(0, ec - 1)
				end

				updating_selection = true
				if vim.fn.mode():match("[vV\22]") then
					vim.cmd("normal! \27")
				end
				vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
				vim.cmd("normal! v")
				vim.api.nvim_win_set_cursor(0, { er + 1, ec })
				updating_selection = false
			end

			vim.api.nvim_create_autocmd("ModeChanged", {
				group = vim.api.nvim_create_augroup("UserTreesitterSelection", { clear = true }),
				pattern = "[vV\22]:*",
				callback = function(ev)
					if not updating_selection then
						ts_node_stacks[ev.buf] = nil
					end
				end,
			})

			vim.keymap.set("n", "gnn", function()
				local ok, node = pcall(vim.treesitter.get_node)
				if not ok or not node then
					return
				end
				local buf = vim.api.nvim_get_current_buf()
				ts_node_stacks[buf] = { node }
				select_ts_node(node)
			end, { desc = "Treesitter: Init AST Selection" })

			vim.keymap.set("x", "<CR>", function()
				local buf = vim.api.nvim_get_current_buf()
				local stack = ts_node_stacks[buf]
				if not stack or #stack == 0 then
					local cr = vim.api.nvim_replace_termcodes("<CR>", true, false, true)
					vim.api.nvim_feedkeys(cr, "n", false)
					return
				end
				local current = stack[#stack]
				local sr, sc, er, ec = current:range()
				local parent = current:parent()
				while parent do
					local psr, psc, per, pec = parent:range()
					if psr ~= sr or psc ~= sc or per ~= er or pec ~= ec then
						table.insert(stack, parent)
						select_ts_node(parent)
						return
					end
					parent = parent:parent()
				end
			end, { desc = "Treesitter: Expand AST Node" })

			vim.keymap.set("x", "<BS>", function()
				local buf = vim.api.nvim_get_current_buf()
				local stack = ts_node_stacks[buf]
				if not stack or #stack <= 1 then
					local bs = vim.api.nvim_replace_termcodes("<BS>", true, false, true)
					vim.api.nvim_feedkeys(bs, "n", false)
					return
				end
				table.remove(stack)
				select_ts_node(stack[#stack])
			end, { desc = "Treesitter: Shrink AST Node" })
		end,
	},
}
