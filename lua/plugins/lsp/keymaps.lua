local map = require('utils').map

-- LSP 挂载后注册缓冲区键位
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local buf = ev.buf

        -- 声明跳转
        map('n', 'gD', vim.lsp.buf.declaration, 'Declaration', { buffer = buf })

        -- 诊断
        map('n', 'gl', vim.diagnostic.open_float, 'Diagnostic: Show', { buffer = buf })
        map('n', '<leader>lj', function() vim.diagnostic.jump { count = 1 } end, 'Diagnostic: Next', { buffer = buf })
        map('n', '<leader>lk', function() vim.diagnostic.jump { count = -1 } end, 'Diagnostic: Previous', { buffer = buf })
        map('n', '<leader>lq', vim.diagnostic.setloclist, 'Diagnostic: Location List', { buffer = buf })

        -- LSP 动作
        map({ 'n', 'v' }, '<leader>la', vim.lsp.buf.code_action, 'Code Action', { buffer = buf })
        map('n', '<leader>lr', vim.lsp.buf.rename, 'Rename', { buffer = buf })
        map('n', '<leader>ls', vim.lsp.buf.signature_help, 'Signature Help', { buffer = buf })

        local client = vim.lsp.get_client_by_id(ev.data.client_id)

        -- 引用高亮（每个缓冲区独立 group，避免多客户端冲突）
        if client and client:supports_method('textDocument/documentHighlight', ev.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('lsp-highlight-' .. buf, { clear = true })

            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                buffer = buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                buffer = buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.clear_references,
            })

            -- 断开时清理
            vim.api.nvim_create_autocmd('LspDetach', {
                group = vim.api.nvim_create_augroup('lsp-detach-' .. buf, { clear = true }),
                once = true,
                callback = function(ev2)
                    vim.lsp.buf.clear_references()
                    vim.api.nvim_clear_autocmds { group = highlight_augroup, buffer = ev2.buf }
                end,
            })
        end

        -- inlay hint 切换
        if client and client:supports_method('textDocument/inlayHint', ev.buf) then
            map('n', '<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = ev.buf }) end, 'Inlay Hints')
        end
    end,
})

-- LSP 健康检查
map('n', '<leader>li', '<cmd>checkhealth vim.lsp<cr>', 'Check Health')
