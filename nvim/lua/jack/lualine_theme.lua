-- Custom line theme, v minor tweak on default
local base = require('onedark.colors')

local overrides = {
  --pink = '#ff00ff',
}

local colors = vim.tbl_extend('force', base, overrides)

local theme = {
  normal = {
    a = { fg = colors.black, bg = colors.green, gui = 'bold' },
    b = { fg = colors.fg, bg = colors.bg3 },
    c = { fg = colors.fg, bg = colors.none },
  },
  insert = {
    a = { fg = colors.black, bg = colors.blue, gui = 'bold' },
  },
  visual = {
    a = { fg = colors.black, bg = colors.purple, gui = 'bold' },
  },
  replace = {
    a = { fg = colors.black, bg = colors.red, gui = 'bold' },
  },
  command = {
    a = { fg = colors.black, bg = colors.yellow, gui = 'bold' },
  },
  terminal = {
    a = { fg = colors.black, bg = colors.cyan, gui = 'bold' },
  },
  inactive = {
    a = { fg = colors.light_grey, bg = colors.bg0, gui = 'bold' },
    b = { fg = colors.light_grey, bg = colors.none},
    c = { fg = colors.light_grey, bg = colors.none },
  },
}

return theme
