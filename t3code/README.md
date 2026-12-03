# Use lilfrogtheme in T3 Code

Use the [Rex palette](../rex/lilfrogtheme.ghostty) in T3 Code with a soft green paper canvas, sage sidebar, forest green accents, selection-green user bubbles, and chocolate plum Markdown highlights.

This self-contained environment theme targets T3 Code (`version: 1` theme schema, checked with T3 Code `0.1.14-nightly.20261202.5597`). No extension or plugin is required.

## Install and select the theme

From the repository root, publish and apply the theme in one step with the T3 Code CLI:

```sh
t3 theme set ./t3code/lilfrogtheme.json
```

If `t3` is not on your `PATH`, use `~/.t3/bin/t3 theme set ./t3code/lilfrogtheme.json`.

This publishes the file as `lilfrogtheme` under `~/.t3/userdata/themes/lilfrogtheme.json` (or `$T3CODE_HOME/userdata/themes/lilfrogtheme.json`) and switches both this server's web app and the local desktop app to `lilfrogtheme`.

You can also select **Light** mode and **lilfrogtheme** in **Settings → Appearance** once published. To switch back to the default theme, run `t3 theme set t3-code` or `t3 theme clear`.

## Palette and styling notes

- Core roles keep the exact Rex anchors: `#f2f5ec` paper canvas and terminal background, `#344332` deep green ink, `#fafbf6` lifted surfaces, `#47753b` forest green primary actions and cursor, `#d7e5c9` selection green for user message bubbles and active rows, `#ad4652` red errors, `#866318` amber warnings, and `#456c9c` steel blue updates/links.
- Supporting UI surfaces match the existing desktop surfaces in `orca/app.json` (`#e5ebdd` sidebar and code blocks, `#c5d1bb` borders, `#b9cca9` input borders), with `#586652` for muted text on sage surfaces to preserve WCAG AA contrast.
- Scoped light-mode CSS uses T3 Code's documented `.chat-markdown` selector to apply chocolate plum (`#5f464b`) to Markdown headings, bold text, and inline code, steel blue (`#456c9c`) to links, and forest green (`#47753b`) to blockquote borders.
- This theme provides light mode only and leaves dark mode unchanged. Environment themes apply to T3 Code web and desktop clients; mobile clients do not use them.
