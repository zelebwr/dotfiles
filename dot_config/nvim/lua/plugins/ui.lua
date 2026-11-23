return {
    -- 1. Project-Wide Diagnostics & Quickfix Drawer: trouble.nvim
    {
        'folke/trouble.nvim',
        cmd = 'Trouble',
        opts = {},
        keys = {
            {
                '<leader>xx',
                '<cmd>Trouble diagnostics toggle<CR>',
                desc = 'Diagnostics (Workspace) [Trouble]',
            },
            {
                '<leader>xX',
                '<cmd>Trouble diagnostics toggle filter.buf=0<CR>',
                desc = 'Buffer Diagnostics [Trouble]',
            },
            {
                '<leader>xq',
                '<cmd>Trouble qflist toggle<CR>',
                desc = 'Quickfix list [Trouble]',
            },
        },
    },

    -- 2. Highlighted TODO / FIXME Comments: todo-comments.nvim
    {
        'folke/todo-comments.nvim',
        event = { 'BufReadPost', 'BufNewFile' },
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = {},
        keys = {
            {
                '<leader>xt',
                '<cmd>Trouble todo toggle<CR>',
                desc = 'TODO Comments [Trouble]',
            },
        },
    },

    -- 3. Floating / Toggleable Terminal: snacks.nvim
    {
        'folke/snacks.nvim',
        opts = {
            terminal = {
                enabled = true,
                win = {
                    style = 'float',
                    border = 'rounded',
                },
            },
        },
        keys = {
            {
                '<C-\\>',
                function()
                    Snacks.terminal.toggle()
                end,
                mode = { 'n', 't' },
                desc = 'Toggle Floating Terminal',
            },
        },
    },

    -- 4. Inline Image Viewer for WezTerm: image.nvim
    {
        '3rd/image.nvim',
        build = false, -- Skip LuaRocks/hererocks build
        ft = { 'markdown' },
        event = {
            'BufReadPre *.png',
            'BufReadPre *.jpg',
            'BufReadPre *.jpeg',
            'BufReadPre *.gif',
            'BufReadPre *.webp',
            'BufReadPre *.avif',
        },
        opts = {
            backend = 'sixel',
            processor = 'magick_cli',
            integrations = {
                markdown = {
                    enabled = true,
                    clear_in_insert_mode = false,
                    download_remote_images = true,
                    only_render_image_at_cursor = false,
                    filetypes = { 'markdown' },
                },
            },
            max_height_window_percentage = 50,
            hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
        },
    },

    -- Colorscheem: Catpuccin Macchiato
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        config = function()
            require('catppuccin').setup({
                flavour = 'macchiato',
                transparent_background = true,
                custom_highlights = function(colors)
                    return {
                        CursorLineNr = { fg = colors.lavender, bold = true },
                        LineNr = { fg = colors.subtext1 },
                        LineNrAbove = { fg = colors.subtext1 },
                        LineNrBelow = { fg = colors.subtext1 },
                    }
                end,
            })
            vim.cmd.colorscheme('catppuccin-macchiato')
        end,
    },

    -- Statusline: lualine.nvim
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                theme = 'auto',
                component_separators = '|',
                section_separators = '',
            },
        },
    },
}
