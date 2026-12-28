-- ********** telescope-fzf-native ********** 
-- Make telescope use native finder (instead of lua)
require('telescope').load_extension('fzf')


-- ********** nvim-tree ********** 
local function nvim_tree_attach_func(bufnr)
  local api = require("nvim-tree.api")

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  -- default mappings
  api.config.mappings.default_on_attach(bufnr)

  -- keymap when buffer is active
  vim.keymap.set('n', '<leader>h',     api.tree.toggle_help,  opts('Help'))
end

require("nvim-tree").setup({
  on_attach = nvim_tree_attach_func,
  update_focused_file = {
    enable = true,
  },
  renderer = {
    icons = {
      web_devicons = {
        file = { enable = false },
      },
      git_placement = "after",
    },
  },
  actions = {
    open_file = {
      quit_on_open = true,
    },
  },
})

vim.api.nvim_set_keymap('n', '<leader>e',     ":NvimTreeToggle<cr>", {silent = true, noremap = true})


-- ********** onedark **********
-- Must run before lualine's setup, since we read the colours for our custom lualine theme
require('onedark').setup {
    style = 'warmer',
    transparent = true,
		-- Leave the status line empty so it can be transparent
    highlights = {
        StatusLine = { bg = 'NONE' },
        StatusLineNC = { bg = 'NONE' },
    },
}
require('onedark').load()


-- ********** lualine **********
require('lualine').setup{
  options = {
    theme = require('jack.lualine_theme'),
    refresh = { statusline = 100 }
  },
  sections = {
      lualine_a = {'mode'},
      lualine_b = {'branch'},
      lualine_c = {'filename'},
      lualine_x = {'filetype'},
      lualine_y = {'lsp_status'},
      lualine_z = {'location'}
  },
  extensions = {
    {
      sections = {},
      filetypes = { 'NvimTree' },
    },
  },
}
