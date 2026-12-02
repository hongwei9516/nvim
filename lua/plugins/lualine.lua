local opts = {
    options = {
        -- 无分隔符
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        -- 全局状态栏
        globalstatus = true,
    },
}

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    pattern = '*',
    once = true,
    callback = function() require('lualine').setup(opts) end,
})
