require('snacks').setup {
    bigfile = { enabled = true },
    quickfile = { enabled = true },
    picker = {
        enabled = true,
        ui_select = true, -- 接管原生 vim.ui.select
        layout = 'telescope',
        win = {
            preview = {
                wo = {
                    number = vim.NIL,
                    relativenumber = vim.NIL,
                    statuscolumn = vim.NIL,
                },
            },
        },
        exclude = {
            'Library', -- 排除 macOS 系统资源库缓存，避免搜出海量系统文件
            '.git',
            'node_modules',
        },
    },
    dashboard = {
        enabled = true,
        preset = {
            keys = {
                { icon = ' ', key = 'f', desc = 'Find File', action = ":lua Snacks.dashboard.pick('files')" },
                { icon = ' ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
                { icon = ' ', key = 'g', desc = 'Find Text', action = ":lua Snacks.dashboard.pick('live_grep')" },
                { icon = ' ', key = 'r', desc = 'Recent Files', action = ":lua Snacks.dashboard.pick('oldfiles')" },
                { icon = ' ', key = 'p', desc = 'Projects', action = ":lua Snacks.dashboard.pick('projects')" },
                { icon = ' ', key = 'c', desc = 'Config', action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
                { icon = ' ', key = 's', desc = 'Restore Session', section = 'session' },
                { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
            },
        },
        sections = {
            { section = 'header' },
            { section = 'keys', gap = 1, padding = 1 },
        },
    },
    scratch = {
        enabled = true,
        win = {
            position = 'right',
            width = 0.35,
            backdrop = false, -- 分屏模式下不需要遮罩背景
        },
    },
    words = { enabled = true },
    scroll = { enabled = true },
}

local map = require('utils').map
-- File
map('n', '<leader><space>', function() Snacks.picker.smart() end, 'Smart Files')
map('n', '<leader>sf', function() Snacks.picker.files() end, 'Files')
map('n', '<leader>sr', function() Snacks.picker.recent() end, 'Recent Files')

-- Buffer
map('n', '<leader>/', function()
    Snacks.picker.lines {
        layout = { preset = 'select', preview = 'main' },
    }
end, '/')
map('n', '<leader>bb', function() Snacks.picker.buffers() end, 'Buffers')
map('n', '<leader>bs', function() Snacks.scratch() end, 'Scratch')

-- Grep
map('n', '<leader>sg', function() Snacks.picker.grep() end, 'Grep')
map({ 'n', 'v' }, '<leader>sw', function() Snacks.picker.grep_word() end, 'Current Word')
map('n', '<leader>s/', function() Snacks.picker.grep_buffers { title = 'Live Grep in Open Files' } end, '/ in Open Files')

-- LSP
map('n', 'gd', function() Snacks.picker.lsp_definitions() end, 'Definition')
map('n', 'gD', function() Snacks.picker.lsp_declarations() end, 'Declaration')
map('n', 'gi', function() Snacks.picker.lsp_implementations() end, 'Implementation')
map('n', 'gr', function() Snacks.picker.lsp_references() end, 'References', { nowait = true })
map('n', 'gy', function() Snacks.picker.lsp_type_definitions() end, 'Type Definition')
map(
    'n',
    'gO',
    function()
        Snacks.picker.lsp_symbols {
            layout = {
                preset = 'sidebar',
                preview = 'main',
                layout = {
                    position = 'right',
                    width = 0.20,
                },
            },
            auto_close = false,
            focus = 'list',
        }
    end,
    'Document Symbols'
)
map('n', 'gW', function() Snacks.picker.lsp_workspace_symbols() end, 'Workspace Symbols')
map('n', '<leader>li', '<cmd>checkhealth vim.lsp<cr>', 'Check Health')
map('n', '<leader>lr', vim.lsp.buf.rename, 'Rename')
map('n', '<leader>ls', vim.lsp.buf.signature_help, 'Signature Help')
map({ 'n', 'v' }, '<leader>la', vim.lsp.buf.code_action, 'Code Action')

-- Diagnostic
map('n', '<leader>sd', function() Snacks.picker.diagnostics_buffer() end, 'Buffer Diagnostics')
map('n', '<leader>sD', function() Snacks.picker.diagnostics() end, 'Global Diagnostics')
map('n', 'gl', vim.diagnostic.open_float, 'Diagnostic: Show')

-- Projects
map('n', '<leader>sp', function() Snacks.picker.projects() end, 'Projects')

-- Colorscheme
map('n', '<leader>sC', function() Snacks.picker.colorschemes() end, 'Colorscheme')

-- Neovim
map('n', '<leader>sn', function()
    Snacks.picker.files {
        cwd = vim.fn.stdpath 'config',
        follow = true,
    }
end, 'Neovim Files')

-- Resume
map('n', '<leader>sR', function() Snacks.picker.resume() end, 'Resume')

-- Pickers
map('n', '<leader>sP', function() Snacks.picker.pickers() end, 'Snacks Pickers')

-- Help
map('n', '<leader>sk', function()
    Snacks.picker.keymaps {
        layout = { preset = 'ivy' },
    }
end, 'Keymaps')
map('n', '<leader>sc', function() Snacks.picker.commands() end, 'Commands')
map('n', '<leader>sh', function() Snacks.picker.help() end, 'Help')

-- Zen Mode
map('n', '<leader>z', function() Snacks.zen() end, 'Zen Mode')
map('n', '<leader>Z', function() Snacks.zen.zoom() end, 'Zoom')

-- Lazygit
map('n', '<leader>gg', function() Snacks.lazygit() end, 'Lazygit')

-- Terminal
map({ 'n', 't' }, '<C-/>', function() Snacks.terminal() end, 'Toggle Terminal')

-- Reference Jump
map({ 'n', 't' }, ']]', function() Snacks.words.jump(vim.v.count1) end, 'Next Reference')
map({ 'n', 't' }, '[[', function() Snacks.words.jump(-vim.v.count1) end, 'Prev Reference')

-- Undotree
map(
    'n',
    '<leader>uu',
    function()
        Snacks.picker.undo {
            layout = {
                preset = 'default',
                preview = 'main',
                layout = {
                    position = 'right',
                    width = 0.20,
                },
            },
            auto_close = false,
            focus = 'list',
        }
    end,
    'Undotree'
)

-- Git Log
map(
    'n',
    '<leader>gh',
    function()
        Snacks.picker.git_log_file {
            layout = {
                preset = 'sidebar',
                preview = 'main',
                layout = {
                    position = 'right',
                    width = 0.25,
                },
            },
            auto_close = false,
            focus = 'list',
        }
    end,
    'Git File History'
)

-----------------------------------------------------------------------------------------------------------------------------
_G.dd = function(...) Snacks.debug.inspect(...) end
_G.bt = function() Snacks.debug.backtrace() end

---@diagnostic disable-next-line: duplicate-set-field
vim._print = function(_, ...) dd(...) end

-- Toggle
Snacks.toggle.line_number():map '<leader>ul'
Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '<leader>uL'

Snacks.toggle.option('spell', { name = 'Spelling' }):map '<leader>us'

Snacks.toggle.diagnostics():map '<leader>ud'
Snacks.toggle.inlay_hints():map '<leader>uh'
Snacks.toggle.treesitter():map '<leader>uT'

Snacks.toggle.indent():map '<leader>ug'
Snacks.toggle.dim():map '<leader>uD'

Snacks.toggle.option('conceallevel', { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map '<leader>uc'

-----------------------------------------------------------------------------------------------------------------------------
-- Which-key
local ok, wk = pcall(require, 'which-key')
if ok then
    wk.add {
        -- Search in current buffer
        { '<leader>/', icon = { icon = ' ', color = 'green' } },

        -- Zen mode
        { '<leader>z', icon = { icon = ' ', color = 'purple' } },
        { '<leader>Z', icon = { icon = ' ', color = 'purple' } },
    }
end
