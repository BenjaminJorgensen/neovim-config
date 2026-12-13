local function in_kitty()
  return vim.env.KITTY_WINDOW_ID ~= nil and vim.env.KITTY_LISTEN_ON ~= nil
end

local function set_kitty_padding(value)
  vim.system({ 'kitty', '@', 'set-spacing', 'padding=' .. value }, { detach = true })
end

if in_kitty() then
  set_kitty_padding('0')
end

vim.api.nvim_create_autocmd('VimLeave', {
  callback = function()
    if in_kitty() then
      set_kitty_padding('default')
    end
  end,
})
