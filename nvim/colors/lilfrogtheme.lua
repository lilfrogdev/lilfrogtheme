vim.g.colors_name = nil
vim.o.background = "light"
vim.o.termguicolors = true
vim.cmd("highlight clear")

if vim.g.syntax_on then
  vim.cmd("syntax reset")
end

local palette = require("lilfrogtheme.palette")
local groups = require("lilfrogtheme.highlights").build(palette)

for name, attrs in pairs(groups) do
  vim.api.nvim_set_hl(0, name, attrs)
end

for index = 0, 15 do
  vim.g["terminal_color_" .. index] = palette.ansi[index]
end

vim.g.colors_name = "lilfrogtheme"
