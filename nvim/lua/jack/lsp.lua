-- ******** Servers ********
-- Each server is used if `bin` is on the PATH. Otherwise Mason installs the
-- `mason` package, or the server is skipped if it doesn't have one.
-- `needs` is a tool Mason needs to install it, `requires` one it can't run without.
-- Names and default configs come from nvim-lspconfig's lsp/ directory.
local servers = {
  clangd = { bin = 'clangd', mason = 'clangd' },
  rust_analyzer = { bin = 'rust-analyzer', mason = 'rust-analyzer', requires = 'rustc' },
  pyright = { bin = 'pyright-langserver', mason = 'pyright', needs = 'npm' },
  lua_ls = { bin = 'lua-language-server', mason = 'lua-language-server' },
  ts_ls = { bin = 'typescript-language-server', mason = 'typescript-language-server', needs = 'npm' },
  -- Local LLVM builds only
  tblgen_lsp_server = { bin = 'tblgen-lsp-server' },
  mlir_lsp_server = { bin = 'mlir-lsp-server' },
  mlir_pdll_lsp_server = { bin = 'mlir-pdll-lsp-server' },
}

-- ******** Server config ********
vim.filetype.add({ extension = { pdll = 'pdll' } })

vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })

-- Start `bin` with the compilation database from the project root or its build
-- directory, if there is one. Looked up per project, when the server starts.
local function with_compile_db(bin, flag, file)
  return function(dispatchers, config)
    local cmd = { bin }
    for _, dir in ipairs({ '', 'build' }) do
      local path = config.root_dir and vim.fs.joinpath(config.root_dir, dir, file)
      if path and vim.uv.fs_stat(path) then
        table.insert(cmd, flag .. '=' .. path)
        break
      end
    end
    return vim.lsp.rpc.start(cmd, dispatchers)
  end
end

vim.lsp.config('tblgen_lsp_server', {
  cmd = with_compile_db('tblgen-lsp-server', '--tablegen-compilation-database', 'tablegen_compile_commands.yml'),
})
vim.lsp.config('mlir_pdll_lsp_server', {
  cmd = with_compile_db('mlir-pdll-lsp-server', '--pdll-compilation-database', 'pdll_compile_commands.yml'),
})

-- ******** Enable, using Mason to fill the gaps ********
require('mason').setup({ PATH = 'append' }) -- prefer the system's servers over Mason's

local function mason_install(name, package_name)
  local registry = require('mason-registry')
  registry.refresh(vim.schedule_wrap(function()
    local found, package = pcall(registry.get_package, package_name)
    if not found then
      return vim.notify('Mason has no package ' .. package_name, vim.log.levels.WARN)
    end
    if package:is_installing() then return end
    vim.notify('Mason: installing ' .. package_name)
    package:install({}, vim.schedule_wrap(function(ok)
      if ok then
        vim.lsp.enable(name) -- also attaches to files that are already open
      else
        vim.notify('Mason: failed to install ' .. package_name .. ', see :MasonLog', vim.log.levels.ERROR)
      end
    end))
  end))
end

local function available(tool)
  return not tool or vim.fn.executable(tool) == 1
end

for name, server in pairs(servers) do
  if available(server.requires) then
    if available(server.bin) then
      vim.lsp.enable(name)
    elseif server.mason and available(server.needs) then
      mason_install(name, server.mason)
    end
  end
end

-- ******** Keymaps ********
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLsp', { clear = true }),
  callback = function(event)
    local function map(lhs, rhs, desc, mode)
      vim.keymap.set(mode or 'n', lhs, rhs, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end
    local lsp = vim.lsp.buf

    map('<Leader>lh', lsp.hover, 'Hover')
    map('<Leader>ld', lsp.definition, 'Definition')
    map('<Leader>le', lsp.declaration, 'Declaration')
    map('<Leader>li', lsp.implementation, 'Implementation')
    map('<Leader>lt', lsp.type_definition, 'Type definition')
    map('<Leader>lr', lsp.references, 'References')
    map('<Leader>ln', lsp.rename, 'Rename')
    map('<Leader>ls', lsp.signature_help, 'Signature help')
    map('<Leader>ca', lsp.code_action, 'Code action', { 'n', 'x' })
    map('<Leader>cf', function() lsp.format({ async = true }) end, 'Format', { 'n', 'x' })
  end,
})

-- ******** Diagnostics ********
-- Show the current line's diagnostics at the end of the line, or in full below it
local show_below = false
local function show_diagnostics()
  local current_line = { current_line = true }
  vim.diagnostic.config({
    virtual_text = not show_below and current_line,
    virtual_lines = show_below and current_line,
  })
end
show_diagnostics()

vim.keymap.set('n', '<Leader>m', function()
  show_below = not show_below
  show_diagnostics()
end, { desc = 'Toggle diagnostics inline/below' })
