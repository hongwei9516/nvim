local opts = {}

local loaded = false
local function load_fidget()
    if loaded then return end
    loaded = true

    require('fidget').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupFidget', { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
    group = group,
    once = true,
    callback = load_fidget,
})
