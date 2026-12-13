return {
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            local tree_shitter = require("nvim-treesitter")
            tree_shitter.install { 'lua', 'nix', 'jsx', 'typescript', 'html', "markdown", "markdown_inline"}

            -- Highlighting
            vim.api.nvim_create_autocmd('FileType', {
                pattern = { '<filetype>' },
                callback = function() vim.treesitter.start() end,
            })

            -- Tree Indenting
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        config = function()
            local tree_shitter_object = require("nvim-treesitter-textobjects")
            tree_shitter_object.setup {
                select = {
                    lookahead = true,
                }
            }

            vim.keymap.set({ "x", "o" }, "af", function()
                require "nvim-treesitter-textobjects.select".select_textobject("@function.outer", "textobjects")
            end)
            vim.keymap.set({ "x", "o" }, "if", function()
                require "nvim-treesitter-textobjects.select".select_textobject("@function.inner", "textobjects")
            end)
            vim.keymap.set({ "x", "o" }, "ac", function()
                require "nvim-treesitter-textobjects.select".select_textobject("@class.outer", "textobjects")
            end)
            vim.keymap.set({ "x", "o" }, "ic", function()
                require "nvim-treesitter-textobjects.select".select_textobject("@class.inner", "textobjects")
            end)
            -- You can also use captures from other query groups like `locals.scm`
            vim.keymap.set({ "x", "o" }, "as", function()
                require "nvim-treesitter-textobjects.select".select_textobject("@local.scope", "locals")
            end)
        end,
        event = { 'BufReadPre', 'BufNewFile' },
    },
}
