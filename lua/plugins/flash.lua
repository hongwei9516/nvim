local loaded = false
local opts = {
    modes = {
        -- 如果你不需要 flash 增强原生的 f / F / t / T（或不喜欢按 f 后屏幕变暗），可取消下面注释禁用：
        -- char = { enabled = false },
    },
}

local function load_flash()
    if loaded then return end
    loaded = true

    require('flash').setup(opts)
end

-- 生成带懒加载的触发包装函数
local function flash(action)
    return function()
        load_flash()
        require('flash')[action]()
    end
end

local map = require('utils').map

-- Normal Mode
-- Visual Mode
-- Operator-pending Mode d/y/c + s + label (标签)
map({ 'n', 'x', 'o' }, 's', flash 'jump', 'Flash')

-- 基于 Treesitter 语法树的智能代码块选中/跳转
map({ 'n', 'x', 'o' }, 'S', flash 'treesitter', 'Flash Treesitter')

-- 结合搜索与 Treesitter 节点选中（类似 S，但先输入关键字过滤再选语法节点）
map({ 'o', 'x' }, 'R', flash 'treesitter_search', 'Treesitter Search')

-- 输入 `yr` + 目标标签 + `iw`，无需移动当前光标即可隔空复制远处的单词，完成后光标自动留在原地
map('o', 'r', flash 'remote', 'Remote Flash')

-- 在 `/` 或 `?` 搜索过程中，按 Ctrl+s 动态开关 Flash 跳转标签
map('c', '<c-s>', flash 'toggle', 'Toggle Flash Search')
