local function plugins_complete(arg_lead, cmd_line)
    local selected = {}
    local args = vim.split(cmd_line, '%s+', { trimempty = true })
    -- #args 数组长度
    for i = 2, #args do
        if args[i] ~= arg_lead then selected[args[i]] = true end
    end

    local names = {}
    for _, plugin in ipairs(vim.pack.get()) do
        local name = plugin.spec.name
        if not selected[name] and vim.startswith(name, arg_lead) then table.insert(names, name) end
    end
    -- 按字母排序，补全列表更整齐
    table.sort(names)
    return names
end

vim.api.nvim_create_user_command('PackUpdate', function(args)
    local unique_plugins = nil
    if #args.fargs > 0 then
        local seen = {}
        unique_plugins = {}
        for _, name in ipairs(args.fargs) do
            if not seen[name] then
                seen[name] = true
                table.insert(unique_plugins, name)
            end
        end
    end
    vim.pack.update(unique_plugins, { force = args.bang })
end, { nargs = '*', bang = true, complete = plugins_complete, desc = 'Update plugins via vim.pack' })

vim.api.nvim_create_user_command('PackDel', function(args)
    if #args.fargs == 0 then
        vim.notify('Usage: :PackDel[!] <plugin_name> ...', vim.log.levels.WARN)
        return
    end
    local seen, unique_plugins = {}, {}
    for _, name in ipairs(args.fargs) do
        if not seen[name] then
            seen[name] = true
            table.insert(unique_plugins, name)
        end
    end
    vim.pack.del(unique_plugins, { force = args.bang })
end, { nargs = '*', bang = true, complete = plugins_complete, desc = 'Delete plugins via vim.pack' })
