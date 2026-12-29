return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- lazy-loading isn't supported
  build = ':TSUpdate',
  config = function()
    -- Building parsers needs the tree-sitter CLI (brew install tree-sitter-cli).
    -- Without it, only the parsers bundled with Neovim are available.
    if vim.fn.executable('tree-sitter') == 1 then
      require('nvim-treesitter').install({
        'c', 'cpp', 'lua', 'vim', 'vimdoc', 'javascript', 'html',
        'python', 'typescript', 'tsx', 'rust', 'dockerfile', 'toml', 'mlir', 'tablegen',
      })
    end

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('TreesitterStart', { clear = true }),
      callback = function(ev)
        local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(ev.buf))
        if stat and stat.size > 300 * 1024 then return end
        -- Without a working parser, regex highlighting stays on
        pcall(vim.treesitter.start, ev.buf)
      end,
    })
  end,
}
