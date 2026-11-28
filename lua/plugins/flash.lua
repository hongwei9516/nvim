local map = require('utils').map

local loaded = false
local opts = {
    -- 如果你不需要 flash 增强原生的 f / F / t / T（或不喜欢按 f 后屏幕变暗），可取消下面注释禁用：
    -- modes = {
    --     char = { enabled = false },
    -- },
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

-- 核心快捷键（按下任意一个快捷键时才首次加载 flash.nvim）
map({ 'n', 'x', 'o' }, 's', flash 'jump', 'Flash')
map({ 'n', 'x', 'o' }, 'S', flash 'treesitter', 'Flash Treesitter')
map('o', 'r', flash 'remote', 'Remote Flash')
map({ 'o', 'x' }, 'R', flash 'treesitter_search', 'Treesitter Search')
map('c', '<c-s>', flash 'toggle', 'Toggle Flash Search')
