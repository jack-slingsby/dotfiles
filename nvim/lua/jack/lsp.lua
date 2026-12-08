-- ******** Mason *******
require('mason').setup({})

local lspconfig_defaults = require('lspconfig').util.default_config
lspconfig_defaults.capabilities = vim.tbl_deep_extend(
  'force',
  lspconfig_defaults.capabilities,
  require('cmp_nvim_lsp').default_capabilities()
)

require('mason-lspconfig').setup({
  ensure_installed = { 'lua_ls', 'rust_analyzer', 'clangd', 'ts_ls', 'pyright' },
  handlers = {
    function(server_name)
      require('lspconfig')[server_name].setup({})
    end,
  },
})

vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set('n', '<Leader>lh', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
    vim.keymap.set('n', '<Leader>ld', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
    vim.keymap.set('n', '<Leader>le', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
    vim.keymap.set('n', '<Leader>li', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
    vim.keymap.set('n', '<Leader>lt', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
    vim.keymap.set('n', '<Leader>lr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
    vim.keymap.set('n', '<Leader>ls', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
    vim.keymap.set('n', '<Leader>lr', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
    vim.keymap.set({ 'n', 'x' }, '<leader>cf', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
    vim.keymap.set('n', '<Leader>ca', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
  end,
  --- Bindings: https://neovim.io/doc/user/insert.html#complete_CTRL-Y
})

vim.diagnostic.config({ virtual_text = { current_line = true } })
local toggle_mode_inline = true
local function toggleDiagInline()
  if toggle_mode_inline then
    vim.diagnostic.config({ virtual_lines = { current_line = true } })
    vim.diagnostic.config({ virtual_text = false })
  else
    vim.diagnostic.config({ virtual_lines = false })
    vim.diagnostic.config({ virtual_text = { current_line = true } })
  end
  toggle_mode_inline = not (toggle_mode_inline)
end
vim.keymap.set('n', '<Leader>m', toggleDiagInline)
