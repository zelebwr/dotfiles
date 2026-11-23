return {
    {
        'mfussenegger/nvim-dap',
        dependencies = {
            'rcarriga/nvim-dap-ui',
            'nvim-neotest/nvim-nio',
            'theHamsta/nvim-dap-virtual-text',
            'jay-babu/mason-nvim-dap.nvim',
        },
        keys = {
            {
                '<leader>db',
                function() require('dap').toggle_breakpoint() end,
                desc = '[D]ebug: Toggle [B]reakpoint',
            },
            {
                '<leader>dB',
                function() require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: ')) end,
                desc = '[D]ebug: Conditional [B]reakpoint',
            },
            {
                '<leader>dc',
                function() require('dap').continue() end,
                desc = '[D]ebug: Start / [C]ontinue',
            },
            {
                '<leader>di',
                function() require('dap').step_into() end,
                desc = '[D]ebug: Step [I]nto',
            },
            {
                '<leader>do',
                function() require('dap').step_over() end,
                desc = '[D]ebug: Step [O]ver',
            },
            {
                '<leader>dO',
                function() require('dap').step_out() end,
                desc = '[D]ebug: Step [O]ut',
            },
            {
                '<leader>dt',
                function() require('dap').terminate() end,
                desc = '[D]ebug: [T]erminate Session',
            },
            {
                '<leader>du',
                function() require('dapui').toggle() end,
                desc = '[D]ebug: Toggle [U]I',
            },
            {
                '<leader>de',
                function() require('dapui').eval() end,
                mode = { 'n', 'v' },
                desc = '[D]ebug: [E]valuate Expression',
            },
        },
        config = function()
            local dap = require('dap')
            local dapui = require('dapui')

            -- 1. Wire Mason-installed debug adapters (debugpy, delve, codelldb, js, php)
            require('mason-nvim-dap').setup({
                automatic_installation = false, -- Handled by mason-tool-installer in lsp.lua
                handlers = {},
            })

            -- 2. Configure DAP UI & inline virtual text
            dapui.setup()
            require('nvim-dap-virtual-text').setup({
                commented = true,
            })

            -- 3. Automatically open/close DAP UI when debugging starts/stops
            dap.listeners.before.attach.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.launch.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated.dapui_config = function()
                dapui.close()
            end
            dap.listeners.before.event_exited.dapui_config = function()
                dapui.close()
            end

            -- 4. Clean gutter icons for breakpoints and active execution line
            vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError' })
            vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticWarn' })
            vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'Visual' })
        end,
    },
}
