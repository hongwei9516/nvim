local icons_opts = {}

local ai_opts = {
    mappings = {
        -- 避开 Neovim>=0.12 内置增量选择键位
        around_next = 'aa',
        inside_next = 'ii',
    },
    n_lines = 500, -- 解析行数上限
}

local function get_hipatterns_opts(hipatterns)
    return {
        highlighters = {
            fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
            hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
            todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
            note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
            -- 高亮十六进制颜色字符串 (#rrggbb)
            hex_color = hipatterns.gen_highlighter.hex_color(),
        },
    }
end

-- ==================== 模块加载区 ====================

-- 图标（保持同步加载，确保其他插件在启动期能正常获取 devicons 接口）
require('mini.icons').setup(icons_opts)
MiniIcons.mock_nvim_web_devicons()

-- 首次进入缓冲区时再加载文本对象与高亮规则
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('SetupMiniModules', { clear = true }),
    once = true,
    callback = function()
        require('mini.ai').setup(ai_opts)

        local hipatterns = require 'mini.hipatterns'
        hipatterns.setup(get_hipatterns_opts(hipatterns))
    end,
})
