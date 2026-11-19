# Use lilfrogtheme in Hunk

Use the [Rex palette](../rex/lilfrogtheme.ghostty) in Hunk with green additions, red deletion signs, and Neovim-matched syntax colors.

This native TOML theme is checked with Hunk 0.24.1. Compatibility with other versions has not been checked. No extension or extra package is needed.

## Install and select the theme

Hunk reads `$XDG_CONFIG_HOME/hunk/config.toml` when `XDG_CONFIG_HOME` is set. Otherwise, it reads `~/.config/hunk/config.toml`. Use an absolute path for `XDG_CONFIG_HOME`.

If you already have a config, do not overwrite it or replace it with a link. Merge the root `theme = "lilfrogtheme"` setting from [lilfrogtheme.toml](lilfrogtheme.toml) before the first table header. Add or merge the complete `[themes.lilfrogtheme]` table and its nested `[themes.lilfrogtheme.syntax_scopes]` table. Preserve your other settings.

If you do not have a config, replace `/absolute/path/to/lilfrogtheme` with your checkout path, then run:

```sh
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_home/hunk"
ln -s /absolute/path/to/lilfrogtheme/hunk/lilfrogtheme.toml "$config_home/hunk/config.toml"
```

The link command refuses to overwrite an existing destination. Hunk can save preferences through the link, which changes the linked file in your checkout. Use a copy instead if you want to keep personal preferences separate.

The root `theme = "lilfrogtheme"` setting selects the named theme on the next launch. A repository's `.hunk/config.toml` or an explicit CLI flag can override your user settings. Hunk does not import theme files automatically.

## Choose the background

The reusable config leaves transparency at Hunk's opaque default. To preserve transparency in your personal config, set this root preference before any table headers:

```toml
transparent_background = true
```

Transparency exposes the terminal background for normal content, panels, and line numbers. Added and removed rows, changed text, selections, and notes keep their theme backgrounds. [Use lilfrogtheme in Rex](../rex/README.md) for matching paper colors.

Use `--no-transparent-bg` for an opaque preview even when your config enables transparency.

## Preview two files without changing your config

From the repository root, replace the two sample paths with absolute paths to files you want to compare. The preview uses local port `47658` for its session daemon. If that port is in use, choose another unused port. Run this command in a truecolor terminal:

```sh
scratch="$(mktemp -d)"
mkdir -p "$scratch/config/hunk" "$scratch/state" "$scratch/home" "$scratch/.hunk"
cp hunk/lilfrogtheme.toml "$scratch/config/hunk/config.toml"
(
	cd "$scratch" &&
	env -u HUNK_BIN_PATH HUNK_MCP_PORT=47658 \
		HOME="$scratch/home" USERPROFILE="$scratch/home" \
		XDG_CONFIG_HOME="$scratch/config" XDG_STATE_HOME="$scratch/state" \
		hunk diff --no-extensions --no-transparent-bg \
		--files /absolute/path/to/before.ts /absolute/path/to/after.ts
)
```

This command loads the named theme from the isolated config directory. The empty `.hunk` directory blocks ancestor project config. The isolated home and state directories keep Hunk away from your live config and state. The separate port avoids sharing your normal session daemon. Files remain in the temporary directory after you exit.

## Color and style limits

UI colors use the existing palette, with one derived selection surface. `selectedHunk = "#d5d2cc"` mixes 20% plum (`#5f464b`) with 80% paper (`#f2f5ec`). This warm tint keeps copy selections distinct from green added rows. Added rows use selection green, and removed rows use white paper with red signs and counts. Removed code keeps ordinary syntax colors. Hunk has no separate removed-code foreground setting.

The syntax overrides cover common TypeScript, Lua, and Python scopes with green strings, amber numbers, blue functions, plum keywords, teal types, and readable comments. More-specific rules from the `github-light-default` base can still apply to other scopes. These overrides do not guarantee palette coverage for every language.

Native syntax overrides set foreground colors, not bold, italic, or underline styles. Hunk retains base-theme styling where its renderer supports it. Hunk can also blend selection and intraline backgrounds, so rendered colors are not always exact palette values.
