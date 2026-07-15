vim.wo.wrap = false

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.signcolumn = 'yes'

-- Whitespace
vim.opt.list = false
vim.opt.listchars = { tab = '↦ ', space = '·', extends = '›', precedes = '‹' }
vim.keymap.set('n', '<leader>ws', function()
  vim.opt.list = not vim.opt.list:get()
end, { desc = 'Toggle whitespace characters' })

--vim.o.cmdheight=0
