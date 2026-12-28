vim.wo.wrap = false

vim.opt.nu = true
vim.opt.relativenumber = false

vim.opt.signcolumn = 'yes'

-- Whitespace
vim.opt.list = false
vim.opt.listchars = { tab = '↦ ', space = '·', extends = '›', precedes = '‹' }
vim.keymap.set('n', '<leader>ws', function()
  vim.opt.list = not vim.opt.list:get()
end, { desc = 'Toggle whitespace characters' })

vim.o.cmdheight=0

-- Auto Reload Files
vim.o.autoread = true

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  pattern = "*",
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})
