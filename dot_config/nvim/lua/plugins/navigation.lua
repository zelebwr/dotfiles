return {
	-- Buffer-Based File Explorer: oil.nvim
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			default_file_explorer = true,
			columns = { "icon" },
			view_options = { show_hidden = true },
		},
		keys = {
			{ "-", "<cmd>Oil<CR>", desc = "Open parent directory in Oil" },
			{ "<leader>pv", "<cmd>Oil<CR>", desc = "Open file explorer" },
		},
	},

	-- Terminal-Style Fuzzy Finder: fzf-lua
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = "FzfLua",
		keys = {
			{
				"<leader>ff",
				function()
					require("fzf-lua").files()
				end,
				desc = "[F]ind [F]iles",
			},
			{
				"<leader>fg",
				function()
					require("fzf-lua").live_grep()
				end,
				desc = "[F]ind [G]rep (Live)",
			},
			{
				"<leader>fb",
				function()
					require("fzf-lua").buffers()
				end,
				desc = "[F]ind [B]uffers",
			},
			{
				"<leader>fh",
				function()
					require("fzf-lua").help_tags()
				end,
				desc = "[F]ind [H]elp Tags",
			},
			{
				"<leader>fd",
				function()
					require("fzf-lua").lsp_document_symbols()
				end,
				desc = "[F]ind [D]ocument Symbols",
			},
		},
		opts = {
			"default-title",
		},
	},

	-- Fast On-Screen Jumping: flash.nvim
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash Jump (Snap to Screen Target)",
			},
			{
				"S",
				mode = { "n", "x", "o" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter (Select AST Block)",
			},
		},
	},

	-- Project Hot-File Pinning: harpoon2
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{
				"<leader>ha",
				function()
					require("harpoon"):list():add()
				end,
				desc = "[H]arpoon [A]dd Current File",
			},
			{
				"<leader>hh",
				function()
					local harpoon = require("harpoon")
					harpoon.ui:toggle_quick_menu(harpoon:list())
				end,
				desc = "[H]arpoon [H]ub (Quick Menu)",
			},
			{
				"<leader>1",
				function()
					require("harpoon"):list():select(1)
				end,
				desc = "Harpoon File [1]",
			},
			{
				"<leader>2",
				function()
					require("harpoon"):list():select(2)
				end,
				desc = "Harpoon File [2]",
			},
			{
				"<leader>3",
				function()
					require("harpoon"):list():select(3)
				end,
				desc = "Harpoon File [3]",
			},
			{
				"<leader>4",
				function()
					require("harpoon"):list():select(4)
				end,
				desc = "Harpoon File [4]",
			},
		},
		config = function()
			require("harpoon"):setup()
		end,
	},
}
