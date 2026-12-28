-- ********** bultin ********** 
vim.api.nvim_set_keymap('n', '<c-k>',     ":wincmd k<cr>", {silent = true, noremap = true})
vim.api.nvim_set_keymap('n', '<c-j>',     ":wincmd j<cr>", {silent = true, noremap = true})
vim.api.nvim_set_keymap('n', '<c-h>',     ":wincmd h<cr>", {silent = true, noremap = true})
vim.api.nvim_set_keymap('n', '<c-l>',     ":wincmd l<cr>", {silent = true, noremap = true})
vim.keymap.set('i', 'jk', "<esc>")

-- Copy filepath to clipboard
vim.keymap.set('n', '<leader>p', function()
  local path = vim.fn.expand('%:p')
  vim.fn.setreg('+', path)
  print(path)
end, { desc = 'Show and copy full file path' })

-- ********** telescope ********** 
local telescope_builtins = require('telescope.builtin')
vim.keymap.set('n', '<leader>fr', telescope_builtins.git_files, { desc = 'Telescope files under git (find repo)' })
vim.keymap.set('n', '<leader>ff', telescope_builtins.find_files, { desc = 'Telescope find files (find file)' })
vim.keymap.set('n', '<leader>fg', telescope_builtins.live_grep, { desc = 'Telescope live grep (find grep)' })
vim.keymap.set('n', '<leader>fs', telescope_builtins.grep_string, { desc = 'Telescope grep string under cursor (find sting)' })
vim.keymap.set('v', '<leader>fs', telescope_builtins.grep_string, { desc = 'Telescope grep string under cursor (find sting)' })
vim.keymap.set('n', '<leader>fb', telescope_builtins.buffers, { desc = 'Telescope buffers (find buffers)' })
vim.keymap.set('n', '<leader>fj', telescope_builtins.jumplist, { desc = 'Telescope jumplist (find jumps)' })
vim.keymap.set('n', '<leader>fc', telescope_builtins.current_buffer_fuzzy_find, { desc = 'Telescope current buffer (find buffer)' })

vim.keymap.set('n', '<leader>gs', telescope_builtins.git_status, { desc = 'Git Status (git status)' })

function _G.set_terminal_keymaps()
  local opts = {buffer = 0}
  vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
  vim.keymap.set('t', 'jk', [[<C-\><C-n>]], opts)
  vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
  vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], opts)
  vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], opts)
  vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], opts)
--  vim.keymap.set('t', '<C-w>', [[<C-\><C-n><C-w>]], opts)
end
vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')


-- ********** gitsigns ********** 
require('gitsigns').setup{
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Actions
    --map('n', '<leader>gs', gitsigns.stage_hunk)
    map('n', '<leader>gr', gitsigns.reset_hunk)
    --map('v', '<leader>gs', function() gitsigns.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
    map('v', '<leader>gr', function() gitsigns.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
    map('n', '<leader>gp', gitsigns.preview_hunk_inline)
    map('n', '<leader>gb', function() gitsigns.blame_line{full=false} end)
    map('n', '<leader>gd', gitsigns.diffthis)
    map('n', '<leader>gt', gitsigns.toggle_current_line_blame)
  end
}


-- ******** harpoon ********
local harpoon = require("harpoon")
harpoon:setup()
vim.keymap.set("n", "<leader>qa", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>qw", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<leader>q1", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<leader>q2", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<leader>q3", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<leader>q4", function() harpoon:list():select(4) end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<leader>qs", function() harpoon:list():prev() end)
vim.keymap.set("n", "<leader>qd", function() harpoon:list():next() end)
