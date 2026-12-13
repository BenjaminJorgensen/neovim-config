local formatters = {
    nix = { 'nixfmt' }
}

return {
    'stevearc/conform.nvim',

    opts = {},
    keys = {
        "<leader>F"
    },
    config = function()
        local conform = require("conform")

        vim.keymap.set('n', '<leader>F', function()
            conform.format({ async = true, lsp_format = "fallback" })
        end, { noremap = true })

        conform.setup({
            formatters_by_ft = formatters,
        })
    end
}
