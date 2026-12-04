local opts = {
    ft = 'lua',
    library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    },
}

local group = vim.api.nvim_create_augroup('SetupLazydev', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'lua',
    once = true,
    callback = function() require('lazydev').setup(opts) end,
})
