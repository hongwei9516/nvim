-- conform 格式化
local opts = {
    notify_on_error = false, -- 静默失败
    -- 保存时格式化（仅白名单文件类型）
    format_on_save = function(bufnr)
        local enabled_filetypes = {
            lua = true,
            zsh = true,
        }
        if enabled_filetypes[vim.bo[bufnr].filetype] then return { timeout_ms = 500 } end
        return nil
    end,
    default_format_opts = {
        lsp_format = 'fallback', -- 优先 LSP 格式化
    },
    formatters_by_ft = {
        sh = { 'shfmt' },
        bash = { 'shfmt' },
        zsh = { 'shfmt' },
        lua = { 'stylua' },
        markdown = { 'markdownlint' },
        json = { 'biome', 'prettierd', 'prettier', stop_after_first = true },
        jsonc = { 'biome', 'prettierd', 'prettier', stop_after_first = true },
    },
}

local loaded = false
local function load_conform()
    if loaded then return end
    loaded = true

    require('conform').setup(opts)
end

-- 保存时触发（首次才加载）
local group = vim.api.nvim_create_augroup('SetupConform', { clear = true })
vim.api.nvim_create_autocmd('BufWritePre', {
    group = group,
    once = true,
    callback = function(args)
        load_conform()
        if opts.format_on_save and opts.format_on_save(args.buf) then require('conform').format { bufnr = args.buf, timeout_ms = 500 } end
    end,
})

-- 手动格式化
vim.keymap.set({ 'n', 'v' }, '<leader>lf', function()
    load_conform()
    require('conform').format { async = true }
end, { desc = 'Format' })
