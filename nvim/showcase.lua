local source = debug.getinfo(1, "S").source:sub(2)
local root = vim.fs.dirname(vim.fn.fnamemodify(source, ":p"))
vim.opt.runtimepath = { root, vim.env.VIMRUNTIME }
vim.opt.packpath = {}
vim.o.loadplugins = false
vim.o.exrc = false
vim.o.modeline = false
vim.o.backup = false
vim.o.writebackup = false
vim.o.swapfile = false
vim.o.undofile = false
vim.o.shada = ""
vim.o.shadafile = "NONE"
vim.o.history = 0
vim.o.updatecount = 0
vim.o.number = true
vim.o.relativenumber = false
vim.o.cursorline = true
vim.o.signcolumn = "yes:1"
vim.o.wrap = false
vim.o.splitright = true
vim.o.laststatus = 3
vim.o.showmode = false
vim.o.showcmd = false
vim.o.ruler = false
vim.o.showtabline = 0
vim.o.cmdheight = 1
vim.o.scrolloff = 0
vim.o.sidescrolloff = 0
vim.o.foldenable = false
vim.o.title = true
vim.o.titlestring = "lilfrogtheme | isolated Neovim DEMO"
vim.opt.fillchars = { eob = " ", diff = "·", vert = "│" }
vim.cmd("filetype plugin indent off")
vim.cmd("syntax enable")
vim.cmd.colorscheme("lilfrogtheme")

local function scratch(name, lines, syntax)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_name(buf, name)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].bufhidden = "hide"
  vim.bo[buf].swapfile = false
  vim.bo[buf].undofile = false
  vim.bo[buf].modeline = false
  vim.bo[buf].filetype = syntax or ""
  vim.bo[buf].syntax = syntax or ""
  vim.bo[buf].modified = false
  return buf
end

local sample = vim.split([[local pond = {
  name = "Willow pond",
  season = "spring",
  temperature = 18.5,
  capacity = 24,
  open = true,
  plants = { "iris", "water mint", "lily" },
}

local function describe(name, count)
  local noun = count == 1 and "plant" or "plants"
  return string.format("%s · %d %s", name, count, noun)
end

local function make_plan(garden)
  local plan = {}
  for index, plant in ipairs(garden.plants) do
    plan[index] = {
      name = plant,
      light = index < 3 and "morning" or "shade",
      water = true,
    }
  end
  return plan
end

local plan = make_plan(pond)
local title = describe(pond.name, #plan)
local available = pond.capacity - #plan

if pond.open and available > 0 then
  for _, plant in ipairs(plan) do
    plant.label = plant.name .. " / " .. plant.light
  end
end

return { title = title, plants = plan, room = available }
]], "\n", { trimempty = true })

if vim.env.LILFROG_DEMO == "diff" then
  local before = sample
  local after = vim.deepcopy(sample)
  after[3] = '  season = "summer",'
  after[4] = "  temperature = 22.5,"
  after[7] = '  plants = { "iris", "water mint", "lily", "lotus" },'
  table.remove(after, 6)
  after[30] = "if available > 0 then"
  table.insert(after, 8, 'local greeting = "A little room to grow"')
  table.insert(after, 9, "")
  local left = scratch("pond-before.lua", before, "lua")
  vim.api.nvim_win_set_buf(0, left)
  local left_win = vim.api.nvim_get_current_win()
  vim.wo.winbar = " pond-before.lua | IN-MEMORY DEMO"
  vim.cmd("diffthis")
  vim.wo.foldenable = false
  vim.cmd("vsplit")
  local right = scratch("pond-after.lua", after, "lua")
  vim.api.nvim_win_set_buf(0, right)
  vim.wo.winbar = " pond-after.lua | IN-MEMORY DEMO"
  vim.cmd("diffthis")
  vim.wo.foldenable = false
  vim.o.statusline = " lilfrogtheme  |  REAL DIFF  |  IN-MEMORY DEMO%=%l:%c  |  Lua  "
  vim.api.nvim_create_autocmd("VimResized", {
    group = vim.api.nvim_create_augroup("LilfrogDemoDiffLayout", { clear = true }),
    command = "wincmd =",
  })
  vim.cmd("wincmd =")
  vim.cmd("diffupdate")
  vim.api.nvim_set_current_win(left_win)
  vim.api.nvim_win_set_cursor(0, { 3, 2 })
else
  local code = scratch("pond.lua", sample, "lua")
  vim.api.nvim_win_set_buf(0, code)
  local code_win = vim.api.nvim_get_current_win()
  vim.wo.winbar = " pond.lua | DEMO diagnostics are SYNTHETIC"
  vim.o.statusline = " lilfrogtheme  |  DEMO  |  SYNTHETIC diagnostics%=%l:%c  |  Lua  "

  local ns = vim.api.nvim_create_namespace("lilfrogtheme-demo-diagnostics")
  vim.diagnostic.config({
    virtual_text = { prefix = "●", spacing = 2, source = false },
    virtual_lines = false,
    signs = {
      text = {
        [vim.diagnostic.severity.ERROR] = "E",
        [vim.diagnostic.severity.WARN] = "W",
      },
    },
    underline = true,
    severity_sort = true,
    update_in_insert = false,
  }, ns)
  vim.diagnostic.set(ns, code, {
    {
      lnum = 4, col = 2, end_col = 10,
      severity = vim.diagnostic.severity.WARN,
      message = "SYNTHETIC capacity sample",
      source = "lilfrogtheme DEMO",
    },
    {
      lnum = 28, col = 6, end_col = 15,
      severity = vim.diagnostic.severity.ERROR,
      message = "SYNTHETIC error sample",
      source = "lilfrogtheme DEMO",
    },
  })

  local p = require("lilfrogtheme.palette")
  local rows = {
    { "lilfrogtheme", "Title" },
    { "Exact Rex colors · truecolor", "Comment" },
    { "" },
    { "THEME ROLES", "Title" },
    { "Normal       " .. p.fg, "Normal" },
    { "Paper        " .. p.bg, "Normal" },
    { "Comment      " .. p.ansi[8], "Comment" },
    { "Keyword      " .. p.ansi[5], "Keyword" },
    { "Function     " .. p.ansi[4], "Function" },
    { "String       " .. p.ansi[2], "String" },
    { "Number       " .. p.ansi[3], "Number" },
    { "Type         " .. p.ansi[6], "Type" },
    { "Accent       " .. p.ansi[13], "Special" },
    { "" },
    { "EDITOR GROUPS", "Title" },
    { "Error        DiagnosticError", "DiagnosticError" },
    { "Warning      DiagnosticWarn", "DiagnosticWarn" },
    { "Info         DiagnosticInfo", "DiagnosticInfo" },
    { "Hint         DiagnosticHint", "DiagnosticHint" },
    { "Search       Search", "Search" },
    { "Current      CurSearch", "CurSearch" },
    { "Selection    " .. p.selection_bg, "Visual" },
    { "" },
    { "ANSI PALETTE", "Title" },
  }
  for index = 0, 7 do
    rows[#rows + 1] = {
      string.format("%2d %s    %2d %s", index, p.ansi[index], index + 8, p.ansi[index + 8]),
      "Normal",
      index,
    }
  end
  rows[#rows + 1] = { "" }
  rows[#rows + 1] = { "DEMO diagnostics are SYNTHETIC", "Title" }
  rows[#rows + 1] = { "No server · no files · no plugins", "Comment" }

  local lines = {}
  for index, row in ipairs(rows) do
    lines[index] = " " .. row[1]
  end
  local palette = scratch("lilfrogtheme palette", lines)
  local marks = vim.api.nvim_create_namespace("lilfrogtheme-demo-palette")
  for index, row in ipairs(rows) do
    if row[2] then
      vim.api.nvim_buf_set_extmark(palette, marks, index - 1, 1, {
        end_col = #lines[index], hl_group = row[2], priority = 100,
      })
    end
    if row[3] then
      for _, swatch in ipairs({ { 1, row[3] }, { 15, row[3] + 8 } }) do
        local group = "LilfrogDemoAnsi" .. swatch[2]
        local ink = (swatch[2] == 7 or swatch[2] == 15) and p.fg or p.bg
        vim.api.nvim_set_hl(0, group, { fg = ink, bg = p.ansi[swatch[2]] })
        vim.api.nvim_buf_set_extmark(palette, marks, index - 1, swatch[1], {
          end_col = swatch[1] + 2, hl_group = group, priority = 110,
        })
      end
    end
  end
  vim.bo[palette].modifiable = false
  vim.cmd("vsplit")
  vim.api.nvim_win_set_buf(0, palette)
  vim.api.nvim_win_set_width(0, 38)
  vim.wo.number = false
  vim.wo.cursorline = false
  vim.wo.signcolumn = "no"
  vim.wo.winbar = " lilfrogtheme palette"
  vim.wo.winfixwidth = true
  vim.api.nvim_set_current_win(code_win)
  vim.api.nvim_win_set_cursor(0, { 17, 2 })
end

vim.cmd("redraw!")
