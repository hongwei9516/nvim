-- 复制时高亮
vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

-- 切回 Neovim / 离开终端时自动刷新外部修改的文件（checktime）
vim.api.nvim_create_autocmd({ 'FocusGained', 'TermClose', 'TermLeave' }, {
    group = vim.api.nvim_create_augroup('AutoReloadFile', { clear = true }),
    callback = function()
        if vim.o.buftype ~= 'nofile' then vim.cmd 'checktime' end
    end,
})

-- 重新打开文件时自动恢复上次退出时的光标位置
-- vim.b --> Buffer Variables
vim.api.nvim_create_autocmd('BufReadPost', {
    group = vim.api.nvim_create_augroup('RestoreCursor', { clear = true }),
    callback = function(ev)
        local exclude = { 'gitcommit', 'gitrebase' }
        local buf = ev.buf
        if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].last_loc then return end
        vim.b[buf].last_loc = true
        local mark = vim.api.nvim_buf_get_mark(buf, '"')
        local lcount = vim.api.nvim_buf_line_count(buf)
        if mark[1] > 0 and mark[1] <= lcount then pcall(vim.api.nvim_win_set_cursor, 0, mark) end
    end,
})

local close_with_q_group = vim.api.nvim_create_augroup('CloseWithQ', { clear = true })

-- 特定辅助窗口（help、qf、man 等）按 q 直接关闭
vim.api.nvim_create_autocmd('FileType', {
    group = close_with_q_group,
    pattern = { 'help', 'man', 'qf', 'lspinfo', 'checkhealth', 'notify', 'nvim-undotree' },
    callback = function(ev)
        vim.bo[ev.buf].buflisted = false
        vim.keymap.set('n', 'q', '<cmd>close<cr>', { buffer = ev.buf, silent = true, desc = 'Close window' })
    end,
})

-- Diff 模式下按 q 关闭 gitsigns 对比窗口并退出 diff 模式
vim.api.nvim_create_autocmd('OptionSet', {
    group = close_with_q_group,
    pattern = 'diff',
    callback = function()
        if vim.wo.diff then
            vim.keymap.set('n', 'q', function()
                vim.cmd 'diffoff!'
                for _, win in ipairs(vim.api.nvim_list_wins()) do
                    local buf = vim.api.nvim_win_get_buf(win)
                    if vim.api.nvim_buf_get_name(buf):match '^gitsigns://' then vim.api.nvim_win_close(win, true) end
                end
            end, { buffer = true, silent = true, desc = 'Quit diff mode' })
        else
            pcall(vim.keymap.del, 'n', 'q', { buffer = true })
        end
    end,
})

vim.api.nvim_create_autocmd('VimResized', {
    group = vim.api.nvim_create_augroup('AutoResizeSplits', { clear = true }),
    callback = function()
        -- 处于 Zen 模式时保持当前窗口最大化
        if vim.g.zen_mode then
            vim.cmd 'wincmd |'
            vim.cmd 'wincmd _'
            return
        end

        local current_tab = vim.api.nvim_get_current_tabpage()
        vim.cmd 'tabdo wincmd ='
        vim.api.nvim_set_current_tabpage(current_tab)
    end,
    desc = 'Auto resize splits when terminal window is resized',
})

-- 当 gitsigns 状态更新（如 git commit / checkout / stage）时，立即刷新 lualine
vim.api.nvim_create_autocmd('User', {
    pattern = 'GitSignsUpdate',
    group = vim.api.nvim_create_augroup('LualineGitRefresh', { clear = true }),
    callback = function()
        local ok, lualine = pcall(require, 'lualine')
        if ok then lualine.refresh { place = { 'statusline' } } end
    end,
})

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == 'lua_ls' then
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
        end
    end,
})
