return {
    {
        'nvim-neotest/neotest',
        dependencies = {
            'nvim-neotest/nvim-nio',
            'nvim-lua/plenary.nvim',
            'antoinemadec/FixCursorHold.nvim',
            'nvim-treesitter/nvim-treesitter',

            -- Polyglot Test Adapters
            'nvim-neotest/neotest-python',
            'fredrikaverpil/neotest-golang',
            'rouge8/neotest-rust',
            'marilari88/neotest-vitest',
            'nvim-neotest/neotest-jest',
            'olimorris/neotest-phpunit',
        },
        keys = {
            {
                '<leader>tr',
                function() require('neotest').run.run() end,
                desc = '[T]est: [R]un Nearest',
            },
            {
                '<leader>tf',
                function() require('neotest').run.run(vim.fn.expand('%')) end,
                desc = '[T]est: Run [F]ile',
            },
            {
                '<leader>ta',
                function() require('neotest').run.run(vim.uv.cwd()) end,
                desc = '[T]est: Run [A]ll (Project)',
            },
            {
                '<leader>tl',
                function() require('neotest').run.run_last() end,
                desc = '[T]est: Run [L]ast',
            },
            {
                '<leader>td',
                function() require('neotest').run.run({ strategy = 'dap' }) end,
                desc = '[T]est: [D]ebug Nearest',
            },
            {
                '<leader>tx',
                function() require('neotest').run.stop() end,
                desc = '[T]est: Stop / Cancel (e[X]it)',
            },
            {
                '<leader>ts',
                function() require('neotest').summary.toggle() end,
                desc = '[T]est: Toggle [S]ummary Tree',
            },
            {
                '<leader>to',
                function() require('neotest').output.open({ enter = true, auto_close = true }) end,
                desc = '[T]est: Show [O]utput Popup',
            },
            {
                '<leader>tO',
                function() require('neotest').output_panel.toggle() end,
                desc = '[T]est: Toggle [O]utput Panel',
            },
            {
                ']t',
                function() require('neotest').jump.next({ status = 'failed' }) end,
                desc = 'Next Failed [T]est',
            },
            {
                '[t',
                function() require('neotest').jump.prev({ status = 'failed' }) end,
                desc = 'Previous Failed [T]est',
            },
        },
        config = function()
            require('neotest').setup({
                adapters = {
                    require('neotest-python')({
                        dap = { justMyCode = false },
                        runner = 'pytest',
                    }),
                    require('neotest-golang')({
                        warn_test_name_dupes = false,
                    }),
                    require('neotest-rust'),
                    require('neotest-vitest'),
                    require('neotest-jest')({
                        jestCommand = 'npm test --',
                    }),
                    require('neotest-phpunit'),
                },
                status = {
                    virtual_text = true,
                },
                output = {
                    open_on_run = true,
                },
            })
        end,
    },
}
