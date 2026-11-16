local p = require("lilfrogtheme.palette")
local a = p.ansi
local theme = {}
local accents = {
  normal = a[5],
  insert = a[2],
  visual = a[13],
  replace = a[1],
  command = a[3],
  terminal = a[6],
}

for mode, accent in pairs(accents) do
  theme[mode] = {
    a = { fg = accent, bg = p.selection_bg, gui = "bold" },
    b = { fg = p.fg, bg = p.selection_bg },
    c = { fg = p.fg, bg = p.selection_bg },
  }
end

theme.inactive = {
  a = { fg = a[8], bg = a[7] },
  b = { fg = a[8], bg = a[7] },
  c = { fg = a[8], bg = a[7] },
}

return theme
