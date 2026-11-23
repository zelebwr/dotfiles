return {
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = {
            'mason-org/mason.nvim',
            'mason-org/mason-lspconfig.nvim',
            'WhoIsSethDaniel/mason-tool-installer.nvim',
            'saghen/blink.cmp',
        },
        config = function()
            require('mason').setup()

            -- 1. Pass blink.cmp LSP capabilities to all language servers (Neovim 0.11+)
            vim.lsp.config('*', {
                capabilities = require('blink.cmp').get_lsp_capabilities(),
            })

            vim.lsp.config('lua_ls', {
                settings = {
                    Lua = {
                        runtime = { version = 'LuaJIT' },
                        diagnostics = { globals = { 'vim' } },
                        workspace = { checkThirdParty = false },
                        telemetry = { enable = false },
                    },
                },
            })

            -- 2. Attach LSP keymaps automatically whenever any server connects to a buffer
            vim.api.nvim_create_autocmd('LspAttach', {
                group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
                callback = function(event)
                    local client = vim.lsp.get_client_by_id(event.data.client_id)

                    -- Let pyright handle hover docs (K) while ruff handles fast linting & fixes
                    if client and client.naem == 'ruff' then
                        client.server_capabilities.hoverProvider = false
                    end

                    local map = function(keys, func, desc)
                        vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
                    end

                    map('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
                    map('gr', function() require('fzf-lua').lsp_references() end, '[G]oto [R]eferences')
                    map('K', vim.lsp.buf.hover, 'Hover Documentation')
                    map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
                    map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
                end,
            })

            -- 3. Install servers (including Marksman for Markdown) and enable automatically
            require('mason-lspconfig').setup({
                ensure_installed = {
                    'pyright',
                    'clangd',
                    'html',
                    'cssls',
                    'vtsls',
                    'gopls',
                    'rust_analyzer',
                    'dockerls',
                    'marksman',
                    'lua_ls',
                    'intelephense',
                    'sqls',
                    'yamlls',
                    'bashls',
                    'docker_compose_language_service',
                    'tailwindcss',
                },
                automatic_enable = true,
            })

            require('mason-tool-installer').setup({
                ensure_installed = {
                    -- Formatters
                    'prettierd',
                    'stylua',
                    'gofumpt',
                    'goimports',
                    'clang-format',
                    'pint',
                    'shfmt',
                    -- Linters
                    'eslint_d',
                    'golangci-lint',
                    'phpstan',
                    'sqlfluff',
                    'hadolint',
                    'yamllint',
                    'shellcheck',
                    -- Debug Adapters (DAP)
                    'debugpy',
                    'delve',
                    'codelldb',
                    'js-debug-adapter',
                    'php-debug-adapter',
                },
                auto_update = false,
                run_on_start = true,
                start_delay = 3000, -- For instant startup purposes
            })
        end,
    },
}
