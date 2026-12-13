--[[
_     ____  ____
| |   / ___||  _ \
| |   \___ \| |_) |
| |___ ___) |  __/
|_____|____/|_|

--]]


local lsp_servers = {

    -- Lua
    lua_ls = {
        settings = {
            Lua = {
                diagnostics = {
                    globals = { "vim" }
                }
            }
        }
    },

    clangd = {},

    -- Nix
    nixd = {},

    -- Typescript
    ts_ls = {},
    tailwindcss = {},

}

-- BLINK.CMP
local bink_ops = {
    keymap = {
        preset = 'default',
        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<Up>'] = { 'select_prev', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<Down>'] = { 'select_next', 'fallback' },
        ['<Tab>'] = { 'select_and_accept', 'fallback' },
    },

    cmdline = {
        keymap = {
            ['<C-j>'] = { 'select_next', 'fallback' },
            ['<C-k>'] = { 'select_prev', 'fallback' },
            ['<Down>'] = { 'select_next', 'fallback' },
            ['<Up>'] = { 'select_prev', 'fallback' },
            ['<CR>'] = { 'accept_and_enter', 'fallback' },
        },
    },



    completion = {
        menu = {
            auto_show = true,
        },
        list = {
            selection = { auto_insert = false, preselect = false }
        },
        documentation = { auto_show = true, auto_show_delay_ms = 1000 },
        ghost_text = { enabled = false },
    },



    -- (Default) list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

    -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
    -- You may use a lua implementation instead by using `implementation = "lua"`
    -- See the fuzzy documentation for more information
    fuzzy = { implementation = "rust" }
}


-- LspConfig
local lsp_config = function(_, opts)
    -- Lsp

    for server, config in pairs(opts.servers) do
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
    end


    vim.diagnostic.config({ virtual_text = true })
    vim.api.nvim_create_autocmd('LspAttach', {
        desc = 'LSP keymaps',
        callback = function(event)
            local buf_opts = { buffer = event.buf }
            vim.keymap.set('n', 'gd', vim.lsp.buf.definition, buf_opts)
            vim.keymap.set('n', 'K', vim.lsp.buf.hover, buf_opts)
            vim.keymap.set('n', '<leader>ws', vim.lsp.buf.workspace_symbol, buf_opts)
            vim.keymap.set('n', '<leader>k', vim.diagnostic.open_float, buf_opts)
            vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = 1, float = true }) end, buf_opts)
            vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = -1, float = true }) end, buf_opts)
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, buf_opts)
            vim.keymap.set('n', '<leader>rr', vim.lsp.buf.references, buf_opts)
            vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, buf_opts)
            vim.keymap.set('i', '<C-h>', vim.lsp.buf.signature_help, buf_opts)
        end,
    })


    -- Formatting
end

return {
    -- Blink.CMP
    {
        'saghen/blink.cmp',
        version = '1.10.2',
        dependencies = {
            'saghen/blink.lib',
            -- optional: provides snippets for the snippet source
            'rafamadriz/friendly-snippets',
        },
        build = function()
            require('blink.cmp').build():pwait()
        end,

        opts = bink_ops,
        event = { "InsertEnter", "CmdLineEnter" }
    },

    -- LSP config
    {
        'neovim/nvim-lspconfig',
        event = { 'BufReadPre', 'BufNewFile' },
        config = lsp_config,
        opts = {
            servers = lsp_servers
        }
    }
}
