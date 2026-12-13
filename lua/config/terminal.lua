local terminal = {
    buf = nil,
    win = nil,
    job_id = nil,
    prev_win = nil,
    prev_buf = nil,
}

-- TODO: Open this from the bottom of the screen

terminal.open = function()
    -- If terminal window is already valid, switch to it.
    if terminal.win and vim.api.nvim_win_is_valid(terminal.win) then
        vim.api.nvim_set_current_win(terminal.win)
        vim.cmd('startinsert')
        return
    end

    -- Save current window and buffer to restore later
    terminal.prev_win = vim.api.nvim_get_current_win()
    terminal.prev_buf = vim.api.nvim_get_current_buf()

    -- Reuse terminal buffer if it exists
    local buf = nil
    if terminal.buf and vim.api.nvim_buf_is_loaded(terminal.buf) then
        buf = terminal.buf
    else
        buf = vim.api.nvim_create_buf(false, true)
    end

    -- Open terminal in the current window (fullscreen)
    vim.api.nvim_win_set_buf(terminal.prev_win, buf)

    -- Launch terminal if it's new
    -- Consider unflatten?
    if not terminal.buf then
        terminal.job_id = vim.fn.jobstart(vim.o.shell, {
            term = true,
            env = { NEOVIM_TERMINAL = 'NEOVIM' },
        })

        -- Auto close buffer when terminal exits (registered once per terminal instance)
        vim.api.nvim_create_autocmd('TermClose', {
            buffer = buf,
            once = true,
            callback = function()
                terminal.close(true)
            end,
        })
    end

    vim.api.nvim_buf_set_name(buf, 'Terminal')

    -- Enter insert mode
    vim.cmd('startinsert')

    -- Save handles
    terminal.win = terminal.prev_win
    terminal.buf = buf
end

terminal.close = function(force)
    if not terminal.win then return end

    if vim.api.nvim_win_is_valid(terminal.win) then
        -- Switch back to previous buffer if valid
        if terminal.prev_buf and vim.api.nvim_buf_is_loaded(terminal.prev_buf) then
            vim.api.nvim_win_set_buf(terminal.win, terminal.prev_buf)
        else
            vim.api.nvim_win_close(terminal.win, false)
        end
        terminal.win = nil
    end

    -- Force cleanup after terminal exit
    if force then
        if terminal.buf and vim.api.nvim_buf_is_loaded(terminal.buf) then
            vim.api.nvim_buf_delete(terminal.buf, { force = true })
        end

        if terminal.job_id then
            vim.fn.jobstop(terminal.job_id)
        end

        terminal.buf = nil
        terminal.job_id = nil
    end
end

terminal.toggle = function()
    if not terminal.win or not vim.api.nvim_win_is_valid(terminal.win) then
        terminal.open()
    else
        terminal.close()
    end
end

return terminal
