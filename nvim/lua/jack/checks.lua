-- Warn at startup about anything this config needs that's missing
local tools = {
  { 'git', 'plugins' },
  { 'rg', 'telescope grep' },
  { 'cmake', 'telescope-fzf' },
  { 'cc', 'treesitter, telescope-fzf' },
  { 'tree-sitter', 'treesitter' },
  { 'npm', 'pyright, ts_ls' },
}

local missing = {}
if vim.fn.has('nvim-0.12') == 0 then
  table.insert(missing, 'nvim 0.12+')
end
for _, tool in ipairs(tools) do
  if vim.fn.executable(tool[1]) == 0 then
    table.insert(missing, tool[1] .. ' (' .. tool[2] .. ')')
  end
end

if #missing > 0 then
  vim.api.nvim_create_autocmd('VimEnter', {
    once = true,
    callback = vim.schedule_wrap(function()
      -- With cmdheight=0 the message would be drawn over straight away
      local cmdheight = vim.o.cmdheight
      vim.o.cmdheight = 1
      vim.notify('Missing: ' .. table.concat(missing, ', '), vim.log.levels.WARN)
      vim.defer_fn(function() vim.o.cmdheight = cmdheight end, 5000)
    end),
  })
end
