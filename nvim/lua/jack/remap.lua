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


-- ********** gitsigns ********** 
require('gitsigns').setup{
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

		local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
    end

    -- Actions
    map('n', '<leader>gp', gitsigns.preview_hunk_inline, 'Preview hunk')
    map('n', '<leader>gb', gitsigns.blame_line, 'Blame line')
    map('n', '<leader>gd', gitsigns.diffthis, 'Diff against index')
    map('n', '<leader>gt', gitsigns.toggle_current_line_blame, 'Toggle line blame')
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
