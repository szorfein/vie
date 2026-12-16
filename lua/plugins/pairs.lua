return {
    {
        'nvim-mini/mini.pairs',
        version = false, -- main branch
        enabled = false,
        --event = 'InsertEnter',
        --event = 'BufReadPost',
        event = 'VeryLazy',
        opts = {
            modes = { insert = true, command = true, terminal = false },
            -- skip autopair when next character is one of these
            skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
            -- skip autopair when the cursor is inside these treesitter nodes
            skip_ts = { 'string', 'comment' },
            -- skip autopair when next character is closing pair
            -- and there are more closing pairs than opening pairs
            skip_unbalanced = true,
            -- better deal with markdown code blocks
            markdown = true,
        },
        config = function(_, opts)
            require('mini.pairs').setup(opts)
        end,
    },
    {
        'm4xshen/autoclose.nvim',
        event = 'VeryLazy',
        config = function()
            require('autoclose').setup({
                config = {
                    keys = {
                        ['('] = { escape = false, close = true, pair = '()' },
                        ['['] = { escape = false, close = true, pair = '[]' },
                        ['{'] = { escape = false, close = true, pair = '{}' },
                        ['>'] = { escape = true, close = false, pair = '<>' },
                        [')'] = { escape = true, close = false, pair = '()' },
                        [']'] = { escape = true, close = false, pair = '[]' },
                        ['}'] = { escape = true, close = false, pair = '{}' },
                        ['"'] = { escape = true, close = true, pair = '""' },
                        ["'"] = { escape = true, close = true, pair = "''" },
                        ['`'] = { escape = true, close = true, pair = '``' },
                    },
                    options = {
                        disabled_filetypes = { 'text' },
                        disable_when_touch = false,
                        touch_regex = '[%w(%[{]',
                        pair_spaces = false,
                        auto_indent = true,
                        disable_command_mode = false,
                    },
                },
            })
        end,
    },
}
