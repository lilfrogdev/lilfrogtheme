# Use lilfrogtheme in Pi

Use the exact [Rex palette](../rex/lilfrogtheme.ghostty) in Pi with green accents, plum headings and tool titles, and Neovim-matched syntax colors.

## Install and select the theme

Use an existing Pi installation. The theme follows the Pi 1.4.0 schema and needs no packages, extensions, or theme plugins.

1. Replace `/absolute/path/to/lilfrogtheme` with your checkout path, then run:

   ```sh
   mkdir -p ~/.pi/agent/themes
   ln -s /absolute/path/to/lilfrogtheme/pi/lilfrogtheme.json ~/.pi/agent/themes/lilfrogtheme.json
   ```

   If the destination already exists, inspect it before changing it. The command does not overwrite existing themes.

2. In an open Pi session, run `/reload` to discover the manually added theme.
3. Open `/settings`, select **Theme**, and choose `lilfrogtheme`.

Pi saves the selection in its `theme` setting. Run `/reload` after editing the linked file or changing a theme loaded from another source.

## Match the terminal background

Pi does not set the global terminal background. [Import lilfrogtheme into Rex](../rex/README.md) for the matching paper background, `#f2f5ec`.

This truecolor theme uses fixed RGB values. It does not follow arbitrary changes to the terminal palette. Pi theme JSON controls colors, not bold or italic styles.

Tool panels use paper while pending, white after success, and pale green after failure. Error labels use red where Pi's renderer assigns the `error` color. Theme colors cannot selectively recolor every tool's failure body.

## Preview without saving a selection

From the repository root, run this command in a truecolor terminal:

```sh
pi --offline --no-session --no-extensions --no-mcp --no-skills --no-prompt-templates --no-context-files --no-themes --theme ./pi/lilfrogtheme.json --use-theme lilfrogtheme --no-tools --no-approve
```

The flags follow Pi 1.4.0's CLI. The command loads this theme for one run without changing the saved selection. It disables automatic network activity and session persistence. Leave the prompt empty to avoid a model request.
