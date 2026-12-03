local map = require('utils').map

-- gitsigns
local opts = {
    attach_to_untracked = true,
    -- 侧栏符号
    signs = {
        add = { text = '+' }, ---@diagnostic disable-line: missing-fields
        change = { text = '~' }, ---@diagnostic disable-line: missing-fields
        delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
        topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
        changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    on_attach = function(bufnr)
        local gitsigns = require 'gitsigns'
        local buf_opts = { buffer = bufnr }

        -- 变更块导航（diff 模式沿用原生）
        map('n', ']c', function()
            if vim.wo.diff then
                vim.cmd.normal { ']c', bang = true }
            else
                gitsigns.nav_hunk 'next'
            end
        end, 'Next git change', buf_opts)

        map('n', '[c', function()
            if vim.wo.diff then
                vim.cmd.normal { '[c', bang = true }
            else
                gitsigns.nav_hunk 'prev'
            end
        end, 'Previous git change', buf_opts)

        -- 可视化模式
        map('v', '<leader>gs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Stage hunk', buf_opts)
        map('v', '<leader>gr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Reset hunk', buf_opts)

        -- 普通模式
        map('n', '<leader>gs', gitsigns.stage_hunk, 'Stage hunk', buf_opts)
        map('n', '<leader>gr', gitsigns.reset_hunk, 'Reset hunk', buf_opts)
        map('n', '<leader>gS', gitsigns.stage_buffer, 'Stage buffer', buf_opts)
        map('n', '<leader>gR', gitsigns.reset_buffer, 'Reset buffer', buf_opts)
        map('n', '<leader>gp', gitsigns.preview_hunk, 'Preview hunk', buf_opts)
        map('n', '<leader>gi', gitsigns.preview_hunk_inline, 'Preview hunk inline', buf_opts)
        map('n', '<leader>gb', function() gitsigns.blame_line { full = true } end, 'Blame line', buf_opts)
        map('n', '<leader>gd', gitsigns.diffthis, 'Diff against index', buf_opts)
        map('n', '<leader>gD', function() gitsigns.diffthis '~' end, 'Diff against last commit', buf_opts)
        map('n', '<leader>gQ', function() gitsigns.setqflist 'all' end, 'Quickfix list (all files in repo)', buf_opts)
        map('n', '<leader>gq', gitsigns.setqflist, 'Quickfix list (all changes in this file)', buf_opts)

        -- 开关
        map('n', '<leader>tb', gitsigns.toggle_current_line_blame, 'Blame line', buf_opts)
        map('n', '<leader>tw', gitsigns.toggle_word_diff, 'Word diff', buf_opts)

        -- 文本对象
        map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, 'text object inside hunk', buf_opts)
    end,
}

-- 首次进入缓冲区时初始化
local gitsigns_group = vim.api.nvim_create_augroup('SetupGitsigns', { clear = true })
vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = gitsigns_group,
    once = true,
    callback = function()
        local gitsigns = require 'gitsigns'
        gitsigns.setup(opts) -- 控制 gitsigns 标志显示/隐藏
        gitsigns.toggle_signs(false)
    end,
})
