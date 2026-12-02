local loaded = false

local function load_oil()
    if loaded then return end
    require('oil').setup {
        default_file_explorer = true,
        keymaps = {
            ['<C-v>'] = { 'actions.select', opts = { vertical = true } },
            ['<C-s>'] = { 'actions.select', opts = { horizontal = true } },
            ['<C-h>'] = false,
            ['<C-l>'] = false,
        },
        view_options = {
            show_hidden = true,
        },
    }
    loaded = true
end

vim.keymap.set('n', '-', function()
    load_oil()
    require('oil').open()
end, { desc = 'Open parent directory (Oil)' })

-- 拦截任何目录打开事件（包括 nvim . 和 :e subdir）
local oil_augroup = vim.api.nvim_create_augroup('SetupOil', { clear = true })
vim.api.nvim_create_autocmd('BufEnter', {
    group = oil_augroup,
    callback = function(ev)
        local path = vim.api.nvim_buf_get_name(ev.buf)
        if path ~= '' and vim.fn.isdirectory(path) == 1 then
            -- 1. 立即移除当前懒加载监听，后续交给 oil 自己接管
            vim.api.nvim_del_augroup_by_id(oil_augroup)
            -- 2. 加载并初始化 oil
            load_oil()
            -- 3. 手动打开该目录（解决当前空 buffer）
            vim.schedule(function() require('oil').open(path) end)
        end
    end,
})
