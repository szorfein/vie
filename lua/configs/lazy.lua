local list_merge = function(...)
    local lists = {}
    for _, list in ipairs({ ... }) do
        vim.list_extend(lists, list)
    end
    return lists
end

-- Load `lazy.nvim`
require('utils.lazy').install()

-- Load `LazyVim` if possible
require('utils.lazyvim').install()

-- Setup lazy.nvim
require('lazy').setup({
    defaults = {
        lazy = true,
    },
    spec = {
        { 'folke/lazy.nvim', version = '*' },
        require('utils.lazy').find_local_nolazy_spec() or {},
        {
            'LazyVim/LazyVim',
            priority = 10000,
            lazy = false,
            opts = {},
            version = '*',
            config = function() end,
        },
        {
            'folke/snacks.nvim',
            priority = 1000,
            lazy = false,
            opts = {},
            config = function(_, opts)
                local notify = vim.notify
                require('snacks').setup(opts)
                -- HACK: restore vim.notify after snacks setup and let noice.nvim take over
                -- this is needed to have early notifications show up in noice history
                if require('utils.lazy').has('noice.nvim') then
                    vim.notify = notify
                end
            end,
        },
        -- import your plugins
        { import = 'ui' },
        { import = 'plugins' },
    },
    -- Configure any other settings here. See the documentation for more details.
    -- colorscheme that will be used when installing plugins.
    --install = {
    --    colorscheme = { 'catppuccin' },
    --},
    -- automatically check for plugin updates, no thanks
    checker = { enabled = false },

    rocks = {
        enabled = false,
    },

    change_detection = { enabled = false },

    -- https://github.com/NvChad/starter/blob/main/lua/configs/lazy.lua
    performance = {
        reset_packpath = true,
        cache = {
            enabled = true,
        },
        rtp = {
            disabled_plugins = list_merge({
                'dir',
                '2html_plugin',
                'autoread',
                'editorconfig', -- freeze?
                --'fzf', used in vim-zettel
                'tohtml',
                'getscript',
                'getscriptPlugin',
                'gzip',
                'logipat',
                'man',
                'net',
                'netrw',
                'netrwPlugin',
                'netrwSettings',
                'netrwFileHandlers',
                'matchit',
                'matchparen',
                'tar',
                'tarPlugin',
                'rrhelper',
                'shada',
                'spellfile_plugin',
                'vimball',
                'vimballPlugin',
                'zip',
                'zipPlugin',
                'tutor',
                'rplugin',
                'spellfire',
                'syntax',
                'synmenu',
                'optwin',
                'compiler',
                'bugreport',
                'ftplugin',
            }),
        },
    },
})
