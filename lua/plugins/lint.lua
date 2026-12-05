-- 文件类型 -> linter
local linters_by_ft = {
    markdown = { 'markdownlint' },
}

local loaded = false
local group = vim.api.nvim_create_augroup('lint', { clear = true })
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
    group = group,
    callback = function()
        -- 不可修改的缓冲区跳过（同时拦截 Telescope 预览窗口）
        if not vim.bo.modifiable or vim.bo.buftype ~= '' then return end

        local ft_linters = linters_by_ft[vim.bo.filetype]
        if not ft_linters then return end

        local lint = require 'lint'

        -- 首次命中时初始化
        if not loaded then
            loaded = true
            lint.linters_by_ft = linters_by_ft
        end

        -- 过滤出当前环境中已安装可执行文件的 linter，避免 ENOENT 报错
        local available = vim.tbl_filter(function(name)
            local linter = lint.linters[name]
            if not linter then return false end
            local cmd = type(linter.cmd) == 'function' and linter.cmd() or linter.cmd
            return vim.fn.executable(cmd) == 1
        end, ft_linters)

        if #available > 0 then pcall(lint.try_lint, available) end
    end,
})
