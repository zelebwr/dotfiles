return {
    -- 1. Visual Git signs in the signcolumn, hunk previewing, & inline
    {
        'lewis6991/gitsigns.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        opts = {
            signs = {
                add          = { text = '+' },
                change       = { text = '~' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '+' },
            },
            on_attach = function(bufnr)
                local gs = package.loaded.gitsigns

                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                -- Navigation through Git changes (Hunks)
                map('n', ']h', function()
                    if vim.wo.diff then return ']h' end
                    vim.schedule(function() gs.next_hunk() end)
                    return '<Ignore>'
                end, { expr = true, desc = 'Next git Hunk' })

                map('n', '[h', function()
                    if vim.wo.diff then return '[h' end
                    vim.schedule(function() gs.prev_hunk() end)
                    return '<Ignore>'
                end, { expr = true, desc = 'Previous Git Hunk' })

                -- Actions
                map('n', '<leader>hs', gs.stage_hunk, { desc = 'Stage Git Hunk' })
                map('n', '<leader>hr', gs.reset_hunk, { desc = 'Reset Git Hunk' })
                map('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
                    { desc = 'Stage Selected Lines' })
                map('n', '<leader>hp', gs.preview_hunk, { desc = 'Preview Git Hunk' })
                map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, { desc = 'Git Blame Line' })
                map('n', '<leader>hd', gs.diffthis, { desc = 'Git  Diff Against Index' })
            end,
        },
    },

    -- 2. Vim-Native Interactive Git Client (Commit, Push,  Pull, Branch Log)
    {
        'NeogitOrg/neogit',
        cmd = 'Neogit',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'sindrets/diffview.nvim',
            'ibhagwan/fzf-lua',
        },
        keys = {
            { '<leader>gs', '<cmd>Neogit<CR>', desc = '[G]it [S]tatus (Neogit)' },
        },
        opts = {
            integrations = {
                diffview = true,
                fzf_lua = true,
            },
        },
    },

    -- 3. Side-by-Side Diffs, File History & Merge Conflict Solver
    {
        'sindrets/diffview.nvim',
        cmd = {
            'DiffviewOpen',
            'DiffviewClose',
            'DiffviewToggleFiles',
            'DiffviewFocusFiles',
            'DiffviewFileHistory',
        },
        keys = {
            { '<leader>gd', '<cmd>DiffviewOpen<CR>',        desc = '[G]it [D]iff View' },
            { '<leader>gH', '<cmd>DiffviewFileHistory<CR>', desc = '[G]it File [H]istory' },
            { '<leader>gq', '<cmd>DiffviewClose<CR>',       desc = '[G]it Diff [Q]uit' },
        },
        opts = {},
    },

    -- 4. GitHub Pull Request Reviews & Issues
    {
        'pwntester/octo.nvim',
        cmd = 'Octo',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'ibhagwan/fzf-lua',
            'nvim-tree/nvim-web-devicons',
        },
        keys = {
            { '<leader>gp', '<cmd>Octo pr list<CR>',    desc = '[G]itHub [P]ull Requests' },
            { '<leader>gi', '<cmd>Octo issue list<CR>', desc = '[G]itHub [I]ssues' },
        },
        opts = {
            picker = 'fzf-lua',
            enable_buitiin = true,
        },
    },
}
