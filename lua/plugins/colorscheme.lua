require('catppuccin').setup {
    -- 透明背景
    transparent_background = true,
    -- 透明浮动窗口
    float = { transparent = true, solid = false },
    -- 自动集成
    auto_integrations = true,
    -- 自定义高亮
    custom_highlights = function(colors)
        return {
            SnacksPickerMatch = { fg = colors.red, bold = true },
        }
    end,
}

-- 先 setup 再应用
vim.cmd.colorscheme 'catppuccin-nvim'
