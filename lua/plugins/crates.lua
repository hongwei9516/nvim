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

local map = require('utils').map
local function setup_crates_keymaps(buf)
    local crates = require 'crates'
    local buf_opts = { buffer = buf }

    map('n', '<leader>ct', crates.toggle, 'Toggle crates', buf_opts)
    map('n', '<leader>cr', crates.reload, 'Reload crates', buf_opts)

    map('n', '<leader>cv', crates.show_versions_popup, 'Crate versions', buf_opts)
    map('n', '<leader>cf', crates.show_features_popup, 'Crate features', buf_opts)
    map('n', '<leader>cd', crates.show_dependencies_popup, 'Crate dependencies', buf_opts)

    map('n', '<leader>cu', crates.update_crate, 'Update crate', buf_opts)
    map('v', '<leader>cu', crates.update_crates, 'Update crates', buf_opts)
    map('n', '<leader>ca', crates.update_all_crates, 'Update all crates', buf_opts)
    map('n', '<leader>cU', crates.upgrade_crate, 'Upgrade crate', buf_opts)
    map('v', '<leader>cU', crates.upgrade_crates, 'Upgrade crates', buf_opts)
    map('n', '<leader>cA', crates.upgrade_all_crates, 'Upgrade all crates', buf_opts)

    map('n', '<leader>cx', crates.expand_plain_crate_to_inline_table, 'Expand crate', buf_opts)
    map('n', '<leader>cX', crates.extract_crate_into_table, 'Extract crate', buf_opts)

    map('n', '<leader>cH', crates.open_homepage, 'Crate homepage', buf_opts)
    map('n', '<leader>cR', crates.open_repository, 'Crate repository', buf_opts)
    map('n', '<leader>cD', crates.open_documentation, 'Crate docs', buf_opts)
    map('n', '<leader>cC', crates.open_crates_io, 'crates.io', buf_opts)
    map('n', '<leader>cL', crates.open_lib_rs, 'lib.rs', buf_opts)

    -- Which-key
    local ok, wk = pcall(require, 'which-key')
    if ok then wk.add {
        { '<leader>c', group = 'Crates', icon = { icon = ' ', color = 'orange' }, buffer = buf },
    } end
end

vim.api.nvim_create_autocmd({ 'BufReadPre', 'BufNewFile' }, {
    group = vim.api.nvim_create_augroup('Crates', { clear = true }),
    pattern = 'Cargo.toml',
    callback = function(ev)
        load_crates()
        setup_crates_keymaps(ev.buf)
    end,
})
