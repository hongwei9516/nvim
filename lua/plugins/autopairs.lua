local opts = {
    check_ts = true, -- 注释/字符串中不配对
}
local loaded = false
local function load_autopairs()
    if loaded then return end
    loaded = true

    require('nvim-autopairs').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupAutopairs', { clear = true })
vim.api.nvim_create_autocmd('InsertEnter', {
    group = group,
    once = true,
    callback = load_autopairs,
})
