-- Lua 缓存加载器
vim.loader.enable()

-- UI2(Reduce Hit-Enter Prompt)
require 'ui2'

-- 基础选项设置
require 'config.options'
-- 键位映射
require 'config.keymaps'
-- 自动命令
require 'config.autocmds'
-- 自定义命令
require 'config.commands'

-- 插件
require 'pack'

-- 按键提示
require 'plugins.which-key'
-- 配色主题
require 'plugins.colorscheme'
-- Mini
require 'plugins.mini'
-- 状态栏
require 'plugins.lualine'
-- 模糊查找
require 'plugins.snacks'
-- LSP
require 'plugins.lsp'
-- Lazydev
require 'plugins.lazydev'
-- 代码补全
require 'plugins.cmp'
-- 格式化
require 'plugins.conform'
-- 语法解析
require 'plugins.tree-sitter'
-- 文件浏览器
require 'plugins.oil'
-- 自动配对
require 'plugins.autopairs'
-- 代码跳转
require 'plugins.flash'
-- Rust 依赖
require 'plugins.crates'
-- lint
require 'plugins.lint'
-- Git
require 'plugins.gitsigns'
-- 中英切换
require 'plugins.smart-input'
