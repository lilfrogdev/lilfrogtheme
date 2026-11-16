# Use lilfrogtheme in OpenCode

Use the lilfrogtheme paper background, deep green text, green accents, and plum syntax in OpenCode with the exact [Rex palette](../rex/lilfrogtheme.ghostty).

The self-contained JSON targets native OpenCode v2.3.0. It needs no extension, package, or generator. This is a V2 theme, not the legacy `defs` and `theme` format.

## Install and select the theme

1. Use your existing OpenCode installation. Replace `/absolute/path/to/lilfrogtheme` with your checkout path, then run:

   ```sh
   (
	config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
	target="$config_dir/themes/lilfrogtheme.json"
	if [ -e "$target" ] || [ -L "$target" ]; then
		printf 'Theme destination already exists. Inspect it before changing it.\n' >&2
		exit 1
	fi
	mkdir -p "$config_dir/themes" &&
		ln -s /absolute/path/to/lilfrogtheme/opencode/lilfrogtheme.json "$target"
   )
   ```

   The command refuses an existing file, directory, or symlink. You can copy the JSON instead of linking it, without replacing an existing destination.

2. In your existing `cli.json` under `$XDG_CONFIG_HOME/opencode` or, when unset, `~/.config/opencode`, change only `theme.name` to `"lilfrogtheme"`. Preserve `theme.mode` and every unrelated setting. With `mode` already set to `"light"`, leave it unchanged. Do not replace the whole file with a theme-only example.
3. On its next start, OpenCode discovers the theme as `lilfrogtheme`. The filename determines the name.

Theme selection belongs in `cli.json`, not server `opencode.json` or legacy `tui.json`. A closer project `.opencode/themes/lilfrogtheme.json` overrides the global file with the same name.

This theme provides only light mode. Native V2 falls back to that mode when another mode is requested. There is no dark variant.

## Palette and styling limits

Core text, backgrounds, feedback, syntax, and Markdown roles keep the Rex palette anchors. Selected rows and focused dialog rows use ink on the exact selection fill, `#d7e5c9`. Focused and pressed primary actions use white on green. The focused green also keeps compact diff shortcuts readable on paper. Added and removed diff fills are separate derived tints, with green and red signs.

OpenCode V2 also needs complete hue ramps. The eight families have nine explicit steps each, ordered from dark at `100` to light at `900`. These are derived tints and surfaces of the existing palette, not a second palette.

- Each chromatic family's `200` is its exact anchor. Step `300` is the exact bright anchor, or rose for the plum-based purple family. Orange and yellow share the amber ramp.
- Step `100` mixes the anchor with 35% ink. Steps `400` through `800` mix the bright anchor toward paper by 30%, 50%, 68%, 82%, and 92%. Step `900` mixes step `800` toward white by 70%.
- Gray keeps ink, muted, pale, selection, paper, and white at steps `200`, `400`, `600`, `700`, `800`, and `900`. Steps `300` and `500` are RGB midpoints. Step `100` scales ink's RGB channels by 80%.
- Diff fills mix 6% green or red with 94% white. RGB interpolation rounds each channel to the nearest integer.

The semantic aliases are green `accent`, blue `interactive`, and gray `neutral`. OpenCode uses step `200` directly for prompt and categorical accents.

OpenCode dims the page behind an open dialog with a hardcoded translucent black overlay. The paper background can look gray-green while the command palette or theme picker is open. Press **Esc** to close the dialog and restore the normal page colors. Theme JSON cannot change this overlay. See the [native dialog implementation](https://github.com/anomalyco/opencode/blob/a6b15d33daf6ab7d35569f6d711fdb630b9f04e7/packages/tui/src/ui/dialog.tsx).

Theme JSON controls colors, not fonts or per-token bold, italic, or underline styles. OpenCode itself makes headings bold, comments and some keywords italic, and links underlined. This file cannot change those styles.

The format follows the [pinned V2 schema](https://github.com/anomalyco/opencode/blob/a6b15d33daf6ab7d35569f6d711fdb630b9f04e7/packages/theme/src/tui/schema.ts) and [native resolver](https://github.com/anomalyco/opencode/blob/a6b15d33daf6ab7d35569f6d711fdb630b9f04e7/packages/theme/src/tui/resolve.ts) from OpenCode v2.3.0.

## Preview without your live configuration

This macOS command uses an existing native OpenCode v2.3.0 binary. Run it from the repository root in a truecolor terminal. It creates a private scratch home, config, storage, cache, temporary directory, and empty workspace. It copies no credentials or live configuration.

The guards stop if system configuration, managed preferences, or ancestor project configuration could enter the preview. Inspect those paths separately if a guard stops the command. Do not bypass the guard with your normal environment.

```sh
(
	set -eu
	repo="$PWD"
	test -f "$repo/opencode/lilfrogtheme.json"
	for candidate in \
		'/Library/Application Support/opencode' \
		'/Library/Managed Preferences/ai.opencode.managed.plist' \
		"/Library/Managed Preferences/$(id -un)/ai.opencode.managed.plist" \
		/.opencode /tmp/.opencode /private/.opencode /private/tmp/.opencode \
		/tmp/lilfrogtheme-opencode-trial/.opencode \
		/AGENTS.md /tmp/AGENTS.md /private/AGENTS.md /private/tmp/AGENTS.md \
		/tmp/lilfrogtheme-opencode-trial/AGENTS.md
	do
		if [ -e "$candidate" ] || [ -L "$candidate" ]; then
			printf 'Preview stopped because %s exists.\n' "$candidate" >&2
			exit 1
		fi
	done
	mkdir -p /tmp/lilfrogtheme-opencode-trial
	trial=$(mktemp -d /tmp/lilfrogtheme-opencode-trial/preview.XXXXXX)
	mkdir -p "$trial/home" "$trial/config/opencode/themes" \
		"$trial/data" "$trial/cache" "$trial/state" "$trial/runtime" \
		"$trial/config-dirs" "$trial/data-dirs" "$trial/tmp" "$trial/work"
	cp "$repo/opencode/lilfrogtheme.json" "$trial/config/opencode/themes/lilfrogtheme.json"
	printf '%s\n' '{"theme":{"name":"lilfrogtheme","mode":"light"}}' > "$trial/config/opencode/cli.json"
	printf 'Preview files are in %s\n' "$trial"
	cd "$trial/work"
	env -i \
		PATH=/usr/bin:/bin:/usr/sbin:/sbin \
		HOME="$trial/home" TMPDIR="$trial/tmp" \
		XDG_CONFIG_HOME="$trial/config" XDG_DATA_HOME="$trial/data" \
		XDG_CACHE_HOME="$trial/cache" XDG_STATE_HOME="$trial/state" \
		XDG_RUNTIME_DIR="$trial/runtime" \
		XDG_CONFIG_DIRS="$trial/config-dirs" XDG_DATA_DIRS="$trial/data-dirs" \
		TERM=xterm-256color COLORTERM=truecolor LANG=en_US.UTF-8 \
		OPENCODE_DISABLE_AUTOUPDATE=1 \
		OPENCODE_DISABLE_MODELS_FETCH=1 OPENCODE_DISABLE_FREE_MODELS=1 \
		OPENCODE_CONFIG_PROJECT_DISABLE=1 OPENCODE_DISABLE_CLAUDE_CODE=1 \
		OPENCODE_CONFIG_CONTENT='{"plugins":["-opencode.provider.*","-opencode.warming"],"warming":false}' \
		OPENCODE_CLI_CONFIG_CONTENT='{"plugins":[],"highlights":false,"animations":false}' \
		/opt/homebrew/Cellar/opencode-v2/2.3.0/bin/opencode --standalone
)
```

`--standalone` starts a private server rather than attaching to or restarting an existing service. Its ownership pipe closes when the client exits. Startup can write databases and logs only under the scratch roots when these guards hold.

Leave the prompt empty. Inspect the idle home screen and theme picker only. Do not submit a message, run an agent, connect an account, or use update or package actions. Theme-picker selections affect only the scratch config.

The environment disables automatic updates, catalog fetching, model warming, and non-Console provider plugins. Free Console models are disabled, and the fresh scratch home has no account connection. This is not a network sandbox or a claim of offline operation.

Confirm the picker names `lilfrogtheme`, the mode is light, the background is paper, and the selected row is ink on green selection. Check for a theme error, because native OpenCode falls back to its built-in theme on a load error. An idle home preview does not verify syntax, diagnostics, or diff rendering.
