return { -- TODO: configure keubinding
    '2kabhishek/markit.nvim',
    dependencies = { '2kabhishek/pickme.nvim', 'nvim-lua/plenary.nvim' },
    event = { 'BufReadPre', 'BufNewFile' },
    --opts = {},
    config = function()
        require('markit').setup({})
    end,
}
