local opts = {
    preset = 'modern',
    delay = 200,
    spec = {
        { '<leader>b', group = 'Buffer' },

        { '<leader>g', group = 'Git', mode = { 'n', 'v' } },

        { '<leader>l', group = 'LSP', mode = { 'n', 'v' }, icon = { icon = ' ', color = 'white' } },

        { '<leader>r', group = 'Reload', icon = { icon = ' ', color = 'red' } },

        { '<leader>s', group = 'Search', mode = { 'n', 'v' } },

        { '<leader>t', group = 'Toggle' },

        { '<leader>h', icon = { icon = ' ', color = 'cyan' } },
        { '<leader>w', icon = { icon = ' ', color = 'green' } },
    },
}

-- UI 就绪后初始化
vim.api.nvim_create_autocmd('UIEnter', {
    group = vim.api.nvim_create_augroup('SetupWhichKey', { clear = true }),
    once = true,
    callback = function() require('which-key').setup(opts) end,
})
