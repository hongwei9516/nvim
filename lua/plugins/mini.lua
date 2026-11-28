-- 图标（提供 web-devicons 兼容接口）
require('mini.icons').setup {}
MiniIcons.mock_nvim_web_devicons()

-- mini.ai 文本对象
local ai_opts = {
    mappings = {
        -- 避开 Neovim>=0.12 内置增量选择键位
        around_next = 'aa',
        inside_next = 'ii',
    },
    n_lines = 500, -- 解析行数上限
}

-- 首次进入缓冲区时初始化
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('SetupMiniAi', { clear = true }),
    once = true,
    callback = function() require('mini.ai').setup(ai_opts) end,
})
