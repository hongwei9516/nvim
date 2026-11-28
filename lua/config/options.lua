-- leader 键
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- 禁用 netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwplugin = 1

local options = {

    -- \t 长度为 4 个单位
    tabstop = 4,
    -- <tab> <bs> 一次 4 个单位
    softtabstop = 4,
    -- << >> == 一次 4 个单位
    -- == --> 自动对齐
    shiftwidth = 4,
    -- <tab> --> 空格
    expandtab = true,
    -- 长文本换行自动缩紧对齐
    breakindent = true,

    -- 搜索忽略大小写 \c 强制忽略大小写
    ignorecase = true,
    -- 大写时严格匹配 \C 强制严格匹配
    smartcase = true,

    -- 分屏位置
    splitright = true,
    splitbelow = true,

    -- CursorHold 响应间隔
    -- 诊断信息、gitsigns刷新等依赖 CursorHold 刷新
    updatetime = 250,
    -- 组合键等待时间间隔
    timeoutlen = 300,

    -- a --> always
    mouse = 'a',
    -- 高亮当前行
    cursorline = true,
    -- 上下滚动时预留 8 行视野
    scrolloff = 8,

    -- 不显示模式
    showmode = false,
    -- 不显示命令行
    cmdheight = 0,
    -- 圆角浮动窗口
    winborder = 'rounded',

    -- 实时预览替换
    inccommand = 'split',

    -- 退出前确认 是否保存文件
    confirm = true,

    -- 关闭备份文件
    backup = false,
    -- 关闭缓存文件
    swapfile = false,
    -- 开启回退文件
    undofile = true,
}

for k, v in pairs(options) do
    vim.o[k] = v
end

-- unnamed register --> neovim 默认剪切板
-- plus register --> 系统剪切板
-- 同步上面两个寄存器
-- vim.schedule() --> neovim main event-loop 空闲时执行
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- 显示不可见字符
vim.o.list = true
-- vim.o --> 原始类型, 只能整体覆盖字符串，追加需手动拼接
-- vim.opt --> 返回 vim.Option 对象（需调用 :get() 才能拿到 Lua 原生值）, 支持直接传 Lua Table，支持 :append() / :remove()
vim.opt.listchars = {
    -- \t
    tab = '» ',
    -- 行尾空格
    trail = '·',
    -- 不换行空格（Non-breaking space，Unicode U+00A0）
    nbsp = '␣',
}

-- 诊断显示
vim.diagnostic.config {
    -- 插入模式下不实时刷新
    update_in_insert = false,
    -- 按严重程度排序
    severity_sort = true,
    -- 多来源时才显示来源
    float = { source = 'if_many' },
    -- WARN 及以上加下划线
    underline = { severity = { min = vim.diagnostic.severity.WARN } },
    -- 行尾显示诊断信息（虚拟文本）
    virtual_text = true,
    -- 额外行显示诊断信息（虚拟文本, 含指示线条）
    virtual_lines = false,

    jump = {
        -- 诊断跳转时弹出详情
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float {
                -- buffer number
                bufnr = bufnr,
                -- 诊断范围 当前行
                scope = 'cursor',
                -- 不自动聚焦
                focus = false,
            }
        end,
    },
}
