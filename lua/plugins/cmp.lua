local opts = {
    term = {
        enabled = false,
    },

    keymap = {
        preset = 'enter', -- 回车确认
        ['<C-t>'] = { 'show', 'show_documentation', 'hide_documentation' },
    },

    completion = {
        keyword = {
            range = 'prefix',
        },
    },

    sources = {
        default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
            lazydev = {
                name = 'LazyDev',
                module = 'lazydev.integrations.blink',
                -- make lazydev completions top priority (see `:h blink.cmp`)
                score_offset = 100,
            },
            lsp = {
                transform_items = function(_, items)
                    local line = vim.api.nvim_get_current_line()
                    local cursor_col = vim.api.nvim_win_get_cursor(0)[2]
                    local next_char = line:sub(cursor_col + 1, cursor_col + 1)

                    for _, item in ipairs(items) do
                        local te = item.textEdit
                        if te and te.range then
                            local replaced = line:sub(te.range.start.character + 1, te.range['end'].character)
                            if replaced:find '[{}%,]' then
                                item.textEdit = nil
                                -- 如果光标右边紧挨着自动补全的引号，就去掉补全项自带的尾部引号，避免变成 ''
                                if next_char == "'" or next_char == '"' then
                                    local text = item.insertText or item.label
                                    item.insertText = text:gsub('[\'"]$', '')
                                end
                            end
                        end
                    end
                    return items
                end,
            },
        },
    },

    cmdline = {
        keymap = {
            preset = 'cmdline',
            ['<CR>'] = { 'select_accept_and_enter', 'fallback' },
        },
        completion = {
            list = {
                selection = {
                    -- When `true`, will automatically select the first item in the completion list
                    preselect = false,
                },
            },
        },
    },

    signature = { enabled = true },
}

local loaded = false
local function load_cmp()
    if loaded then return end
    loaded = true

    require('blink-cmp').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupBlinkCmp', { clear = true })
vim.api.nvim_create_autocmd({ 'InsertEnter', 'CmdlineEnter' }, {
    group = group,
    once = true,
    callback = load_cmp,
})
