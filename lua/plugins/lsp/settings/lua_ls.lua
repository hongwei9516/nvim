-- lua_ls 配置
return {
    -- on_init = function(client)
    --     -- 格式化交给 conform + stylua
    --     client.server_capabilities.documentFormattingProvider = false
    --     client.server_capabilities.documentRangeFormattingProvider = false
    --
    --     -- 工作区已有 .luarc.json 时尊重用户配置
    --     if client.workspace_folders then
    --         local path = client.workspace_folders[1].name
    --         if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
    --     end
    --
    --     -- 默认配置：面向 Neovim 的 Lua 环境
    --     client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
    --         runtime = {
    --             version = 'LuaJIT',
    --             -- 按 Neovim 方式解析模块路径
    --             path = {
    --                 'lua/?.lua',
    --                 'lua/?/init.lua',
    --             },
    --         },
    --         workspace = {
    --             checkThirdParty = false,
    --             library = {
    --                 vim.env.VIMRUNTIME,
    --                 vim.api.nvim_get_runtime_file('lua/lspconfig', false)[1],
    --                 vim.fn.stdpath 'config',
    --             },
    --         },
    --     })
    -- end,
    settings = {
        Lua = {
            diagnostics = {
                globals = { 'vim' },
            },
            completion = {
                callSnippet = 'Replace',
            },
        },
    },
}
