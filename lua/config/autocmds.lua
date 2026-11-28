-- 复制时高亮
vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

--- 自定义命令构建
---@param cmd string[]
---@param cwd string
---@param name string
local function custom_cmd_build(cmd, cwd, name)
    vim.system(cmd, { cwd = cwd }, function(out)
        vim.schedule(function()
            -- 在操作系统（Unix/Linux/macOS 和 Windows）的通用惯例中，0 代表程序执行成功（Success），而任何非零整数（1、2、127 等）都代表执行失败或出错（Error）
            if out.code ~= 0 then
                local output = (out.stderr and out.stderr ~= '') and out.stderr or out.stdout or ''
                if output == '' then output = 'No output for build command.' end
                vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
            else
                vim.notify(('Build succeeded for %s'):format(name), vim.log.levels.INFO)
            end
        end)
    end)
end

-- blink.cmp 构建
local function cmp_build()
    local lib, _ = pcall(vim.cmd.packadd, 'blink.lib')
    local cmp, _ = pcall(vim.cmd.packadd, 'blink.cmp')

    if lib and cmp then
        require('blink.cmp')
            .build()
            :map(function()
                vim.schedule(function() vim.notify('Build succeeded for blink.cmp', vim.log.levels.INFO) end)
            end)
            :catch(function()
                vim.schedule(function() vim.notify('Build failed for blink.cmp', vim.log.levels.ERROR) end)
            end)
    end
end

vim.api.nvim_create_autocmd('PackChanged', {
    group = vim.api.nvim_create_augroup('pack-hook', { clear = true }),
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if kind ~= 'install' and kind ~= 'update' then return end

        -- fzf-native 需要 make
        -- 在 Lua 中，只有 false 和 nil 为假，数字 0 也是真（Truthy）。
        if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
            custom_cmd_build({ 'make' }, ev.data.path, name)
            return
        end

        -- blink.cmp 需要 cargo
        if name == 'blink.cmp' and vim.fn.executable 'cargo' == 1 then
            cmp_build()
            return
        end

        -- 更新 treesitter 解析器
        if name == 'nvim-treesitter' then
            if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
            pcall(function() vim.cmd 'TSUpdate' end)
            return
        end
    end,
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

-- 特定辅助窗口（help、qf、man 等）按 q 直接关闭
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('CloseWithQ', { clear = true }),
    pattern = { 'help', 'man', 'qf', 'lspinfo', 'checkhealth', 'notify' },
    callback = function(ev)
        vim.bo[ev.buf].buflisted = false
        vim.keymap.set('n', 'q', '<cmd>close<cr>', { buffer = ev.buf, silent = true, desc = 'Close window' })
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
