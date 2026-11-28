local loaded = false
local available_parsers = {}

---@param buf integer
---@param language string
local function treesitter_try_attach(buf, language)
    if not vim.api.nvim_buf_is_valid(buf) then return end
    if not vim.treesitter.language.add(language) then return end

    vim.treesitter.start(buf, language)

    -- treesitter 缩进（语言提供 indents 查询时启用）
    local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil
    if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
end

local group = vim.api.nvim_create_augroup('SetupTreesitter', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    callback = function(args)
        local buf, filetype = args.buf, args.match

        local language = vim.treesitter.language.get_lang(filetype)
        if not language then return end

        -- 1. 优先内置/已安装解析器（无需加载 nvim-treesitter）
        if vim.treesitter.language.add(language) then
            treesitter_try_attach(buf, language)
            return
        end

        -- 2. 内置不存在时，用 nvim-treesitter 按需安装
        local ts = require 'nvim-treesitter'

        if not loaded then
            loaded = true
            local parsers = { 'bash', 'diff', 'html', 'luadoc' }
            ts.install(parsers)
            available_parsers = ts.get_available()
        end

        if vim.tbl_contains(available_parsers, language) then
            -- 安装完成后自动挂载
            ts.install(language):await(function() treesitter_try_attach(buf, language) end)
        end
    end,
})
