-- blink.cmp
local opts = {
    keymap = {
        preset = 'enter', -- 回车确认
        ['<C-t>'] = { 'show', 'show_documentation', 'hide_documentation' },
    },

    cmdline = {
        keymap = {
            preset = 'cmdline',
            ['<CR>'] = { 'select_accept_and_enter', 'fallback' },
        },
        completion = {
            list = {
                selection = {
                    -- When `true`, will automatically select the first item in the completion list
                    preselect = false,
                },
            },
        },
    },

    signature = { enabled = true },
}

-- 首次进入插入/命令行模式时初始化
vim.api.nvim_create_autocmd({ 'InsertEnter', 'CmdlineEnter' }, {
    group = vim.api.nvim_create_augroup('SetupBlinkCmp', { clear = true }),
    once = true,
    callback = function() require('blink.cmp').setup(opts) end,
})
