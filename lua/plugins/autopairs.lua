local loaded = false
local function load_autopairs()
    if loaded then return end
    loaded = true

    require('nvim-autopairs').setup {
        check_ts = true, -- 注释/字符串中不配对
    }
end

-- 首次进入插入模式时初始化
vim.api.nvim_create_autocmd('InsertEnter', {
    group = vim.api.nvim_create_augroup('SetupAutopairs', { clear = true }),
    once = true,
    callback = load_autopairs,
})
