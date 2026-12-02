-- LSP 服务器配置
local servers = {
    lua_ls = require 'plugins.lsp.settings.lua_ls',
    stylua = {},
    tombi = require 'plugins.lsp.settings.tombi',
}

-- 非 LSP 工具列表（Linter / Formatter）
local ensure_installed_tools = {
    'shfmt',
    'markdownlint',
    'prettier',
}

-- 合并 LSP 与工具列表，统一交给 mason-tool-installer 管理
local all_tools = vim.list_extend(vim.tbl_keys(servers), ensure_installed_tools)

local mason_opts = {}

local mason_lspconfig_opts = {
    automatic_enable = true,
}

local mason_tool_installer_opts = {
    ensure_installed = all_tools,
    auto_update = true, -- 自动在后台检测并升级已安装的包
    run_on_start = true, -- 触发 load_mason 时自动检查安装
    start_delay = 1000, -- 延迟 1 秒执行，避免抢占首屏渲染资源
    -- debounce_hours = 24, -- 24 小时内不重复检查更新，避免频繁请求 API
}

-- 懒加载的 Mason 命令
local mason_cmds = {
    'Mason',
    'MasonInstall',
    'MasonLog',
    'MasonUninstall',
    'MasonUninstallAll',
    'MasonUpdate',
}

local loaded = false
local function load_mason()
    if loaded then return end
    loaded = true

    -- 移除占位命令
    for _, cmd in ipairs(mason_cmds) do
        pcall(vim.api.nvim_del_user_command, cmd)
    end

    -- 先注册 LSP 配置，再启动 mason
    for name, config in pairs(servers) do
        vim.lsp.config(name, config)
    end

    require('mason').setup(mason_opts)
    require('mason-lspconfig').setup(mason_lspconfig_opts)
    require('mason-tool-installer').setup(mason_tool_installer_opts)
end

-- 首次进入缓冲区时初始化
vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('SetupMason', { clear = true }),
    once = true,
    callback = load_mason,
})

-- Mason 命令占位：调用时才触发懒加载
for _, cmd in ipairs(mason_cmds) do
    vim.api.nvim_create_user_command(cmd, function(args)
        load_mason()
        vim.cmd { cmd = cmd, args = args.fargs, bang = args.bang, smods = args.smods }
    end, {
        nargs = '*',
        bang = true,
        complete = function(_, cmd_line)
            load_mason()
            return vim.fn.getcompletion(cmd_line, 'cmdline')
        end,
    })
end
