require('catppuccin').setup {
    -- 透明背景
    transparent_background = true,
    -- 透明浮动窗口
    float = { transparent = true },

    integrations = {
        -- 关闭 notify 集成
        notify = false,
        -- mini 集成
        mini = {
            enabled = true,
            indentscope_color = '',
        },
    },
    custom_highlights = function(colors)
        return {
            SnacksPickerMatch = { fg = colors.red, bold = true },
        }
    end,
}

-- 先 setup 再应用
vim.cmd.colorscheme 'catppuccin-nvim'
