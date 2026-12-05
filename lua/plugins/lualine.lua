local opts = {
    options = {
        -- 无分隔符
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        -- 全局状态栏
        globalstatus = true,
    },

    sections = {
        lualine_b = {
            'branch',
            {
                'diff',
                source = function()
                    local gitsigns = vim.b.gitsigns_status_dict
                    if gitsigns then
                        return {
                            added = gitsigns.added,
                            modified = gitsigns.changed,
                            removed = gitsigns.removed,
                        }
                    end
                end,
            },
            'diagnostics',
        },
    },
}

local loaded = false
local function load_lualine()
    if loaded then return end
    loaded = true

    require('lualine').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupLualine', { clear = true })
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
    group = group,
    once = true,
    callback = load_lualine,
})
