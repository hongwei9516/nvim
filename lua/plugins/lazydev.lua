local opts = {
    ft = 'lua',
    library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    },
}

local loaded = false
local function load_lazydev()
    if loaded then return end
    loaded = true

    require('lazydev').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupLazydev', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'lua',
    once = true,
    callback = load_lazydev,
})
