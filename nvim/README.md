# Use lilfrogtheme in Neovim

Use lilfrogtheme and the exact [Rex palette](../rex/lilfrogtheme.ghostty) in Neovim. The colorscheme sets a light background and enables truecolor. It includes built-in syntax, Treesitter captures, LSP semantic highlights, diagnostics, and editor UI groups. Emphasis uses bold, not italics or underlines.

## Open an isolated preview

Use Neovim 0.11 or later in a truecolor terminal. From the repository root, run:

```sh
NVIM_LOG_FILE=/dev/null nvim --clean --noplugin -n -i NONE -c 'luafile nvim/showcase.lua'
```

Use a terminal around 140 columns wide and 44 rows tall to see both splits without clipping. The left split contains Lua code and two clearly labelled synthetic diagnostics. The narrower right split shows actual highlight groups and all 16 ANSI colors.

To open the real diff view, run:

```sh
LILFROG_DEMO=diff NVIM_LOG_FILE=/dev/null nvim --clean --noplugin -n -i NONE -c 'luafile nvim/showcase.lua'
```

Both versions are valid Lua in scratch buffers. Neovim's `diffthis` renders the additions, changes, deletions, and changed text. The view does not read Git data.

The preview uses built-in Lua syntax, not downloaded plugins or parsers. It restricts `runtimepath` to this directory and Neovim's built-in runtime, empties `packpath`, and disables filetype plugins. It does not source your configuration or start a language server. All sample buffers stay in memory. Backups, swap files, persistent undo, and ShaDa writes are disabled.

To launch from another directory, use an absolute path to `showcase.lua`. The script resolves its runtime directory from its own path. Exit either view with `:qa!`.

## Load the colorscheme locally

When you choose to adopt the theme, add the repository's `nvim` directory to your `runtimepath` before loading the colorscheme. Replace the path below with your checkout path.

```lua
vim.opt.runtimepath:prepend("/absolute/path/to/lilfrogtheme/nvim")
vim.cmd.colorscheme("lilfrogtheme")
```

The colorscheme has no setup call or dependencies. Its RGB colors do not follow later changes to your terminal palette.

If you already use lualine, set its theme option to `"lilfrogtheme"`. Keep your existing sections and other options.

```lua
require("lualine").setup({
	options = { theme = "lilfrogtheme" },
})
```

Before adoption, intentionally remove or scope the existing `TerminalTheme` `ColorScheme` autocmd that clears `Normal`, `NormalFloat`, `SignColumn`, and `CursorLine`. Replace the hardcoded terminal-ANSI lualine theme if you want matching statusline colors. Loading this colorscheme alone does not defeat those overrides. Keep truecolor enabled after loading it. The isolated preview makes none of these changes to your live configuration.
