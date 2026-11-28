local opts = {}

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('SetupFidget', { clear = true }),
    once = true,
    callback = function() require('fidget').setup(opts) end,
})
