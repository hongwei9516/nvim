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

-- 窗口跳转
map('n', '<C-h>', '<C-w>h', 'Focus left window')
map('n', '<C-j>', '<C-w>j', 'Focus lower window')
map('n', '<C-k>', '<C-w>k', 'Focus upper window')
map('n', '<C-l>', '<C-w>l', 'Focus right window')

-- 窗口调整大小
map('n', '<C-D-h>', '<cmd>vertical resize -2<CR>', 'Decrease window width')
map('n', '<C-D-j>', '<cmd>resize +2<CR>', 'Increase window height')
map('n', '<C-D-k>', '<cmd>resize -2<CR>', 'Decrease window height')
map('n', '<C-D-l>', '<cmd>vertical resize +2<CR>', 'Increase window width')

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
