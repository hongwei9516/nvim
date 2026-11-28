-- 状态栏（其余均用默认值）
require('lualine').setup {
    options = {
        -- 无分隔符
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        -- 全局状态栏
        globalstatus = true,
    },
}
