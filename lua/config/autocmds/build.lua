local M = {}

-- blink.cmp 构建
local function cmp_build()
    local lib, _ = pcall(vim.cmd.packadd, 'blink.lib')
    local cmp, _ = pcall(vim.cmd.packadd, 'blink.cmp')

    if lib and cmp then
        require('blink.cmp')
            .build()
            ---@diagnostic disable-next-line: undefined-field
            :map(function()
                vim.schedule(function() vim.notify('Build succeeded for blink.cmp', vim.log.levels.INFO) end)
            end)
            :catch(function()
                vim.schedule(function() vim.notify('Build failed for blink.cmp', vim.log.levels.ERROR) end)
            end)
    end
end

function M.setup()
    vim.api.nvim_create_autocmd('PackChanged', {
        group = vim.api.nvim_create_augroup('pack-hook', { clear = true }),
        callback = function(ev)
            local name, kind = ev.data.spec.name, ev.data.kind
            if kind ~= 'install' and kind ~= 'update' then return end

            -- blink.cmp 需要 cargo
            if name == 'blink.cmp' and vim.fn.executable 'cargo' == 1 then
                cmp_build()
                return
            end

            -- 更新 treesitter 解析器
            if name == 'nvim-treesitter' then
                if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
                pcall(function() vim.cmd 'TSUpdate' end)
                return
            end
        end,
    })
end

return M
