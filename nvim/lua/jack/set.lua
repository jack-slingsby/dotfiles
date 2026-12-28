vim.o.wrap = false
vim.o.number = true
vim.o.signcolumn = 'yes'
vim.o.cmdheight = 0

-- Whitespace: always mark cut-off lines, toggle the rest
local base = { tab = '  ', extends = '›', precedes = '‹' }
local full = { tab = '↦ ', space = '·', extends = '›', precedes = '‹' }
local show_all = false

vim.o.list = true
vim.opt.listchars = base
vim.keymap.set('n', '<leader>ws', function()
  show_all = not show_all
  vim.opt.listchars = show_all and full or base
end, { desc = 'Toggle whitespace characters' })

-- Reload files changed outside Neovim
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('AutoReload', { clear = true }),
  callback = function()
    if vim.fn.mode() ~= 'c' and vim.fn.getcmdwintype() == '' then
      vim.cmd.checktime()
    end
  end,
})

