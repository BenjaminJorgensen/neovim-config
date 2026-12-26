-- General Vim settings

--==================================================
-- Window Options
--==================================================
vim.opt.laststatus = 2
vim.opt.showtabline = 2
vim.opt.splitright = true
vim.opt.mouse = ''
vim.opt.swapfile = false
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.ruler = true
vim.opt.backspace = { 'indent', 'eol', 'start' }
vim.opt.signcolumn = 'yes'


--==================================================
-- Syntax and Highlighting - Themes
--==================================================
vim.opt.background = 'dark'
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- Colour Column for style programming
-- vim.opt.colorcolumn = '80'
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

-- Make sure that terminals never use spelling
vim.api.nvim_create_autocmd('TermOpen', {
    desc = 'Will turn off spelling for terminal windows',
    callback = function()
        vim.opt_local.spell = false
    end
})

--==================================================
-- Indentation
--==================================================
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.shiftwidth = 4
vim.opt.wrap = false
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', lead = '·'}

--==================================================
-- Undo / Redo
--==================================================
vim.opt.undofile = true
