local opts = {}

local loaded = false
local function load_smart_input()
    if loaded then return end
    loaded = true

    require('smart_input').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupSmartInput', { clear = true })
vim.api.nvim_create_autocmd('InsertEnter', {
    group = group,
    once = true,
    callback = load_smart_input,
})
