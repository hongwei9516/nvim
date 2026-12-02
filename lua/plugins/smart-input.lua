local opts = {}

local group = vim.api.nvim_create_augroup('SetupSmartInput', {
    clear = true,
})

vim.api.nvim_create_autocmd('InsertEnter', {
    group = group,
    once = true,
    callback = function() require('smart_input').setup(opts) end,
})
