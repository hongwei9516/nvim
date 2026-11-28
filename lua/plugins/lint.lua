-- 文件类型 -> linter
local linters_by_ft = {
    markdown = { 'markdownlint' }, -- 需先安装 markdownlint
}

local loaded = false
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
    group = vim.api.nvim_create_augroup('lint', { clear = true }),
    callback = function()
        -- 不可修改的缓冲区跳过
        if not vim.bo.modifiable then return end

        -- 无对应 linter 时跳过
        if not linters_by_ft[vim.bo.filetype] then return end

        local lint = require 'lint'

        -- 首次命中时初始化
        if not loaded then
            loaded = true
            lint.linters_by_ft = linters_by_ft
        end

        lint.try_lint()
    end,
})
