return {
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            local ts = require('nvim-treesitter')

            ts.install({
                'lua',
                'nix',
                'javascript',
                'tsx',
                'typescript',
                'html',
                'markdown',
                'markdown_inline',
                'c',
                'cpp',
            })

            local group = vim.api.nvim_create_augroup('UserTreesitter', { clear = true })
            vim.api.nvim_create_autocmd('FileType', {
                group = group,
                callback = function(args)
                    -- Skip special/UI buffers (such as completion menus, popups, and terminals)
                    if vim.bo[args.buf].buftype ~= '' then
                        return
                    end

                    -- Resolve filetype to parser name and verify the parser is available
                    local lang = vim.treesitter.language.get_lang(args.match)
                    if not lang or not vim.treesitter.language.add(lang) then
                        return
                    end

                    -- Start highlighting and enable experimental nvim-treesitter indentation
                    vim.treesitter.start(args.buf, lang)
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end,
            })
        end,
    },

    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = 'main',
        event = { 'BufReadPre', 'BufNewFile' },
        config = function()
            require('nvim-treesitter-textobjects').setup({
                select = {
                    lookahead = true,
                },
            })

            vim.keymap.set({ 'x', 'o' }, 'af', function()
                require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects')
            end)
            vim.keymap.set({ 'x', 'o' }, 'if', function()
                require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects')
            end)
            vim.keymap.set({ 'x', 'o' }, 'ac', function()
                require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects')
            end)
            vim.keymap.set({ 'x', 'o' }, 'ic', function()
                require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects')
            end)
            vim.keymap.set({ 'x', 'o' }, 'as', function()
                require('nvim-treesitter-textobjects.select').select_textobject('@local.scope', 'locals')
            end)
        end,
    },
}
