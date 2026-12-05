local opts = {
    preset = 'modern',
    delay = 200,
    spec = {
        -- Buffer
        { '<leader>b', group = 'Buffer' },

        -- Search
        { '<leader>s', group = 'Search', mode = { 'n', 'v' } },

        -- LSP
        { '<leader>l', group = 'LSP', mode = { 'n', 'v' }, icon = { icon = ' ', color = 'white' } },

        -- Git
        { '<leader>g', group = 'Git', mode = { 'n', 'v' } },

        -- UI
        { '<leader>u', group = 'UI' },

        -- Redo
        { '<leader>r', group = 'Reload', icon = { icon = '󰑓 ', color = 'red' } },

        ------------------------------ Icons ------------------------------
        -- Nohl
        { '<leader>h', icon = { icon = ' ', color = 'cyan' } },

        -- Save
        { '<leader>w', icon = { icon = ' ', color = 'green' } },

        -- Split
        { '<leader>v', icon = { icon = ' ', color = 'azure' } },
        { '<leader>-', icon = { icon = ' ', color = 'azure' } },

        -- Translate
        { '<leader>lt', mode = 'n', icon = { icon = '󰊿 ', color = 'blue' } },
        { '<leader>t', mode = 'v', icon = { icon = '󰊿 ', color = 'blue' } },
    },
}

local loaded = false
local function load_which_key()
    if loaded then return end
    loaded = true

    require('which-key').setup(opts)
end

local group = vim.api.nvim_create_augroup('SetupWhichKey', { clear = true })
vim.api.nvim_create_autocmd('UIEnter', {
    group = group,
    once = true,
    callback = load_which_key,
})
