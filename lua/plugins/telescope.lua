local function get_telescope_opts()
    return {
        defaults = {
            mappings = {
                i = {
                    ['<C-s>'] = 'select_horizontal',
                },
                n = {
                    ['<C-s>'] = 'select_horizontal',
                },
            },
        },
        pickers = {
            find_files = {
                -- 同时覆盖“根目录下的 .git”和“子目录（如 Git Submodule）里的 .git
                file_ignore_patterns = { '^%.git/', '/%.git/' },
            },
        },
        extensions = {
            -- ui-select 用下拉样式
            ['ui-select'] = { require('telescope.themes').get_dropdown {} },
        },
    }
end

-- 首次使用时才真正加载 Telescope
local loaded = false
local function load_telescope()
    if loaded then return end
    loaded = true

    local telescope = require 'telescope'

    telescope.setup(get_telescope_opts())

    -- 可选扩展
    pcall(telescope.load_extension, 'fzf')
    pcall(telescope.load_extension, 'ui-select')
end

-- 懒加载版内置动作
---@param action string
---@param opts? table|function
local function make_builtin(action, opts)
    return function()
        load_telescope()
        local resolved_opts = type(opts) == 'function' and opts() or (opts or {})
        require('telescope.builtin')[action](resolved_opts)
    end
end

-- 两种用法：builtin.find_files / builtin('find_files', opts)
local builtin = setmetatable({}, {
    __index = function(self, action)
        local fn = make_builtin(action)
        rawset(self, action, fn)
        return fn
    end,
    __call = function(_, action, opts) return make_builtin(action, opts) end,
})

local map = require('utils').map

-- 搜索
map('n', '<leader><leader>', builtin.buffers, 'Buffers')
map('n', '<leader>sf', builtin.find_files, 'Files')
map('n', '<leader>sr', builtin.oldfiles, 'Recent Files')
map('n', '<leader>sg', builtin.live_grep, 'Grep')
map({ 'n', 'v' }, '<leader>sw', builtin.grep_string, 'Current Word')
map('n', '<leader>sd', builtin.diagnostics, 'Diagnostics')
map('n', '<leader>ss', builtin.builtin, 'Telescope')
map('n', '<leader>su', builtin.resume, 'Resume')
map('n', '<leader>sc', builtin.commands, 'Commands')
map('n', '<leader>sh', builtin.help_tags, 'Help')

-- 键位映射
map('n', '<leader>sk', builtin('keymaps', function() return require('telescope.themes').get_ivy {} end), 'Keymaps')

-- 当前缓冲区模糊搜索
map(
    'n',
    '<leader>/',
    builtin('current_buffer_fuzzy_find', function() return require('telescope.themes').get_dropdown { previewer = false } end),
    'Fuzzily Search'
)

-- 已打开文件中搜索
map(
    'n',
    '<leader>s/',
    builtin('live_grep', {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
    }),
    '/ in Open Files'
)

-- Neovim 配置文件
map(
    'n',
    '<leader>sn',
    builtin('find_files', {
        cwd = vim.fn.stdpath 'config',
        follow = true,
    }),
    'Neovim Files'
)

-- Neovim 主题
map(
    'n',
    '<leader>sC',
    builtin('colorscheme', {
        enable_preview = true,
    }),
    'Neovim Colorscheme'
)

-- LSP 跳转键位
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = function(ev)
        local buf = ev.buf

        map('n', 'gr', builtin.lsp_references, 'References', { buffer = buf })
        map('n', 'gi', builtin.lsp_implementations, 'Implementation', { buffer = buf })
        map('n', 'gd', builtin.lsp_definitions, 'Definition', { buffer = buf })
        map('n', 'gO', builtin.lsp_document_symbols, 'Document Symbols', { buffer = buf })
        map('n', 'gW', builtin.lsp_dynamic_workspace_symbols, 'Workspace Symbols', { buffer = buf })
        map('n', 'grt', builtin.lsp_type_definitions, 'Type Definition', { buffer = buf })
    end,
})
