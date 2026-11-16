# lilfrogtheme

lilfrogtheme is a light theme for Rex with a soft green background, deep green text, and chocolate plum accents.

![lilfrogtheme in Rex with a palette, YAML, and demo diagnostics](assets/rex-overview.png)

These are native Rex screenshots with a Starship prompt. The demo content is synthetic. Rex renders the colors and dims inactive panes in the overview.

Some existing screenshots show an earlier display label. The palette is unchanged.

![The lilfrogtheme ANSI palette rendered in Rex](assets/rex-palette.png)

## Import into Rex

1. Download [lilfrogtheme.ghostty](rex/lilfrogtheme.ghostty).
2. Open Rex Settings, then **Theme**.
3. Choose **Import** and select the file.

Importing also selects the theme.

The theme sets terminal defaults and ANSI colors. Applications that use their own truecolor can override those colors.

## Reproduce the Rex demo

After import, run each command in a fresh Rex pane from the repository root.

```sh
python3 rex/showcase.py palette
python3 rex/showcase.py code
python3 rex/showcase.py systems
```

The commands use only Python's standard library and ANSI colors 0-15. The palette's hex labels come from the theme file.

Each command clears its pane, centers the content at the current terminal size, and leaves the cursor hidden for capture. To restore the cursor in a reused shell, run `printf '\033[?25h'`.
