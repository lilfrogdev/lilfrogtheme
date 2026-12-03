# lilfrogtheme

lilfrogtheme is a light theme for Rex, Neovim, Pi, Hunk, OpenCode, Orca, and T3 Code with a soft green background, deep green text, and chocolate plum accents.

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

## Use in Neovim

The Neovim colorscheme uses the exact Rex palette with truecolor syntax and editor highlights. It also includes an optional lualine theme.

![lilfrogtheme in Neovim with Lua code, synthetic diagnostics, and highlight samples](assets/nvim-editor.png)

![lilfrogtheme in Neovim with a real diff of two in-memory Lua buffers](assets/nvim-diff.png)

Follow the [Neovim preview and local load instructions](nvim/README.md). The preview runs without your live configuration, plugins, or file writes.

## Use in Pi

The Pi theme uses the same palette with green accents, plum headings and tool titles, and Neovim-matched syntax colors.

Follow the [Pi installation instructions](pi/README.md) to link `pi/lilfrogtheme.json` into `~/.pi/agent/themes/`. Run `/reload`, then choose `lilfrogtheme` under **Theme** in `/settings`.

Pi does not set the global terminal background. Use lilfrogtheme in Rex for matching paper colors. No extra packages or extensions are needed.

## Use in Hunk

The Hunk theme uses the same palette with green additions, red deletion signs, and Neovim-matched syntax colors.

![lilfrogtheme in Hunk with a synthetic TypeScript diff](assets/hunk-diff.png)

This is native Hunk 0.24.1 in Rex with transparency enabled. The TypeScript example is synthetic.

Follow the [Hunk installation and isolated preview instructions](hunk/README.md) to merge or link `hunk/lilfrogtheme.toml` into your Hunk user config. The native named theme is checked with Hunk 0.24.1 and needs no extension.

## Use in OpenCode

The OpenCode theme uses the same palette with green accents, ink-on-green selection, plum headings, and Neovim-matched syntax colors.

![lilfrogtheme selected in the native OpenCode theme picker](assets/opencode-theme.png)

This cropped native OpenCode 2.3.0 preview shows theme selection and focused-row colors. It does not demonstrate syntax or diff rendering.

Follow the [OpenCode installation and isolated preview instructions](opencode/README.md) to link `opencode/lilfrogtheme.json` and select it with `theme.name` in your existing OpenCode `cli.json`. The instructions honor `XDG_CONFIG_HOME`. The self-contained theme provides light mode only and needs no extension.

## Use in Orca

![lilfrogtheme in Orca with a TypeScript editor and the terminal ANSI palette side by side](assets/orca-workspace.png)

Install the plugin from a local checkout with Orca 1.4.246 or later. Run this command from the repository root:

```sh
orca plugin install .
```

In **Settings → Appearance**, choose **Light** mode and set the interface's **Light theme** to **lilfrogtheme**. Leave **Light editor theme** set to **Same as app theme** for matching syntax colors.

Under **Terminal themes**, select **Light**, turn off **Match dark mode**, and set **Light theme** to **lilfrogtheme**.

[See the Appearance settings](assets/orca-appearance.png). The screenshots show Orca 1.4.277 with synthetic workspace content. The plugin has no executable code or permissions and leaves dark mode unchanged.

## Use in T3 Code

![lilfrogtheme in T3 Code with the workspace, integrated terminal, and TypeScript diff](assets/t3code-workspace.png)

Publish and apply the theme from the repository root with the T3 Code CLI:

```sh
t3 theme set ./t3code/lilfrogtheme.json
```

This installs [lilfrogtheme.json](t3code/lilfrogtheme.json) as `lilfrogtheme` in your T3 Code themes directory and switches the local desktop and web app to it. In **Settings → Appearance**, confirm **Light** mode and **lilfrogtheme** are selected.

[See the Appearance settings](assets/t3code-appearance.png) and [T3 Code installation and palette notes](t3code/README.md). The screenshots show T3 Code Nightly (`0.1.14-nightly.20261202.5597`) with synthetic workspace content. The theme provides light mode only and leaves dark mode unchanged.

## Reproduce the Rex demo

After import, run each command in a fresh Rex pane from the repository root.

```sh
python3 rex/showcase.py palette
python3 rex/showcase.py code
python3 rex/showcase.py systems
```

The commands use only Python's standard library and ANSI colors 0-15. The palette's hex labels come from the theme file.

Each command clears its pane, centers the content at the current terminal size, and leaves the cursor hidden for capture. To restore the cursor in a reused shell, run `printf '\033[?25h'`.
