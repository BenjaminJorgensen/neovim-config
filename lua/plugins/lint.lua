
local linters = {
    -- python = {'ruff'}
}


local config = function()
    local nvimlint = require('lint');


    local ruff = nvimlint.linters.ruff
    ruff.args = vim.list_extend(ruff.args or {}, {
        "--ignore", "D,T201"
    })

    nvimlint.linters_by_ft = linters

    -- vim.env.ESLINT_D_PPID = vim.fn.getpid()
    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
        callback = function()
            nvimlint.try_lint()
        end,
    })
end

return {
    'mfussenegger/nvim-lint',
    event = "BufWritePost",
    config = config
}
