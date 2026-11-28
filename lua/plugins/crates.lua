-- crates.nvim：Cargo.toml 依赖管理与补全
local opts = {
    -- 启用内置 in-process 语言服务器（blink.cmp 会自动消费它的 LSP 补全）
    lsp = {
        enabled = true,
        name = 'crates.nvim',
        -- 只开补全，关闭其它动作以免与 rust-analyzer 重复
        actions = true,
        completion = true,
        hover = true,
    },
    -- 补全来源
    completion = {
        -- crate 名补全
        crates = {
            enabled = true,
            min_chars = 3, -- 至少输入 3 字符才搜索
            max_results = 8, -- 最多显示结果数
        },

        -- blink.cmp 的显示样式（kind 文案/图标，采用 Nerd Font Mono 单宽风格）
        -- 注意：blink 的原生 source 尚未实现，这里主要走 LSP 通道
        blink = {
            use_custom_kind = true,
            kind_text = {
                version = 'Version',
                feature = 'Feature',
            },
            kind_icon = {
                version = ' ',
                feature = ' ',
            },
        },
    },
}
local loaded = false
local function load_crates()
    if loaded then return end
    loaded = true

    require('crates').setup(opts)
end

-- 进入 Cargo.toml 时初始化
vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('SetupCrates', { clear = true }),
    pattern = 'Cargo.toml',
    callback = load_crates,
})
