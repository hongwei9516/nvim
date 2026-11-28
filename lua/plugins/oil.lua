local loaded = false
local function load_oil()
    if loaded then return end
    loaded = true

    require('oil').setup {
        default_file_explorer = true, -- 接管 netrw
        keymaps = {
            ['<C-v>'] = { 'actions.select', opts = { vertical = true } }, -- 垂直分屏
            ['<C-s>'] = { 'actions.select', opts = { horizontal = true } }, -- 水平分屏
            -- 避免与窗口切换键冲突
            ['<C-h>'] = false,
            ['<C-l>'] = false,
        },
    }
end

-- - 打开上级目录
vim.keymap.set('n', '-', function()
    load_oil()
    require('oil').open()
end, { desc = 'Open parent directory (Oil)' })

-- 进入 oil 缓冲区时补上 setup
vim.api.nvim_create_autocmd('FileType', {
    pattern = 'oil',
    once = true,
    callback = load_oil,
})
