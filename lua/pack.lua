local function gh(repo) return 'https://github.com/' .. repo end

-- 插件清单（vim.pack 自动安装/更新）
local plugins = {
    -- 按键提示
    gh 'folke/which-key.nvim',

    -- 配色主题
    { src = gh 'catppuccin/nvim', name = 'catppuccin' },

    -- Mini
    gh 'nvim-mini/mini.nvim',

    -- 状态栏
    gh 'nvim-lualine/lualine.nvim',

    -- 模糊查找
    gh 'nvim-lua/plenary.nvim',
    gh 'nvim-telescope/telescope.nvim',
    gh 'nvim-telescope/telescope-ui-select.nvim',

    -- LSP
    gh 'j-hui/fidget.nvim',
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',

    -- Rust
    {
        src = gh 'mrcjkb/rustaceanvim',
        version = vim.version.range '^9',
    },
    {
        src = gh 'saecki/crates.nvim',
        version = 'stable',
    },

    -- 代码片段和补全
    gh 'rafamadriz/friendly-snippets',
    gh 'saghen/blink.lib',
    gh 'saghen/blink.cmp',

    -- 格式化
    gh 'stevearc/conform.nvim',

    -- 语法解析
    { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },

    -- 文件浏览器
    gh 'stevearc/oil.nvim',

    -- 自动配对
    gh 'windwp/nvim-autopairs',

    -- 代码跳转
    gh 'folke/flash.nvim',

    -- lint
    gh 'mfussenegger/nvim-lint',

    -- Git
    gh 'lewis6991/gitsigns.nvim',

    gh 'hongwei9516/smart-input.nvim',
}

if vim.fn.executable 'make' == 1 then table.insert(plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end

vim.pack.add(plugins)
