local map = require('utils').map
------------------------------ Normal ------------------------------
-- 保存 / 退出 / 重启
map('n', '<leader>w', '<cmd>write<cr>', 'Save')
map('n', '<leader>q', '<cmd>quit<cr>', 'Quit')
map('n', '<leader>rl', '<cmd>restart<cr>', 'Restart')

-- 清除搜索高亮
map('n', '<leader>h', '<cmd>nohl<cr>', 'Nohl')

-- 缓冲区
map('n', '<S-h>', '<cmd>bprevious<cr>', 'Previous buffer')
map('n', '<S-l>', '<cmd>bnext<cr>', 'Next buffer')
map('n', '<leader>bd', '<cmd>bdelete<cr>', 'Delete buffer')
map('n', '<leader>re', '<cmd>e<cr>', 'Edit')

-- 窗口跳转
map('n', '<C-h>', '<C-w>h', 'Focus left window')
map('n', '<C-j>', '<C-w>j', 'Focus lower window')
map('n', '<C-k>', '<C-w>k', 'Focus upper window')
map('n', '<C-l>', '<C-w>l', 'Focus right window')

map('n', '<leader>-', '<cmd>split<cr>', '-')
map('n', '<leader>v', '<cmd>vsplit<cr>', '|')

-- 窗口调整大小
map('n', '<C-D-h>', '<cmd>vertical resize -2<CR>', 'Decrease window width')
map('n', '<C-D-j>', '<cmd>resize +2<CR>', 'Increase window height')
map('n', '<C-D-k>', '<cmd>resize -2<CR>', 'Decrease window height')
map('n', '<C-D-l>', '<cmd>vertical resize +2<CR>', 'Increase window width')

map('n', 'J', 'mzJ`z', 'Join lines without moving cursor', { silent = false })

map('n', '<leader>rw', [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], 'Replace word', { silent = false })
map('n', '<leader>X', '<cmd>!chmod +x %<CR>', 'Executable')

-- native undotree
map('n', '<leader>tu', function()
    vim.cmd.packadd 'nvim.undotree'
    require('undotree').open()
end, 'Undotree')

------------------------------ Insert ------------------------------
-- jk 退出插入模式
map('i', 'jk', '<esc>', 'Exit insert mode')

------------------------------ Visual ------------------------------
-- 缩进时保持 Visual mode
map('x', '<', '<gv^', 'Indent left')
map('x', '>', '>gv^', 'Indent right')

-- 粘贴时不覆盖 unnamed register
map('x', 'p', '"_dP', 'Paste without overwrite register')

-- Visual mode 上下移动文本并自动对齐
map('x', 'J', ":m '>+1<CR>gv=gv", 'Move text down')
map('x', 'K', ":m '<-2<CR>gv=gv", 'Move text up')

----------------------- Delete other buffer ------------------------
-- vim.bo --> buffer options
-- vim.bo[buf] --> 跨缓冲区远程访问
-- buflisted --> 检查后台缓冲区 buf 是否处于 :ls 列表可见状态
map('n', '<leader>bo', function()
    local current_buf = vim.api.nvim_get_current_buf()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if buf ~= current_buf and vim.bo[buf].buflisted then pcall(vim.api.nvim_buf_delete, buf, { force = false }) end
    end
end, 'Delete other buffers')
------------------------------ Zen UI ------------------------------
vim.g.zen_mode = false
local saved_layout = nil

map('n', '<leader>z', function()
    local zen = not vim.g.zen_mode
    vim.g.zen_mode = zen

    vim.o.number = not zen
    vim.o.relativenumber = not zen
    vim.o.signcolumn = zen and 'no' or 'yes'

    -- -- 控制 gitsigns 标志显示/隐藏
    -- pcall(function() require('gitsigns').toggle_signs(not zen) end)

    local has_splits = #vim.api.nvim_tabpage_list_wins(0) > 1

    if zen then
        if has_splits then
            saved_layout = vim.fn.winrestcmd()
            vim.cmd 'wincmd |'
            vim.cmd 'wincmd _'
        else
            saved_layout = nil
        end
    else
        if has_splits then
            if saved_layout then
                vim.cmd(saved_layout)
            else
                vim.cmd 'wincmd ='
            end
        end
        saved_layout = nil
    end
end, 'Zen UI')

---------------------------- Translate -----------------------------
local function bob_translate(text)
    if not text or vim.trim(text) == '' then return end

    local payload = vim.json.encode {
        path = 'translate',
        body = {
            action = 'translateText',
            text = text,
        },
    }

    local script = string.format('Application("com.hezongyidev.Bob").request(%q)', payload)
    vim.system { 'osascript', '-l', 'JavaScript', '-e', script }
end

-- Normal 模式：翻译光标下的单词
map('n', '<leader>tr', function() bob_translate(vim.fn.expand '<cword>') end, 'Translate Word')

-- Visual 模式：翻译选中的文本（支持多行）
map('v', '<leader>t', function()
    -- 退出可视模式以确保 '< 和 '> 标记更新到最新选区
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Esc>', true, false, true), 'nx', false)
    local lines = vim.fn.getregion(vim.fn.getpos "'<", vim.fn.getpos "'>", { type = vim.fn.visualmode() })
    bob_translate(table.concat(lines, '\n'))
end, 'Translate')
