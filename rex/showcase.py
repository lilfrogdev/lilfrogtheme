from __future__ import annotations

import argparse
import shutil
import sys
from dataclasses import dataclass
from pathlib import Path


@dataclass(frozen=True)
class Span:
    text: str
    foreground: int | None = None
    background: int | None = None
    bold: bool = False


Line = list[Span]


def load_theme() -> tuple[str, dict[int, str]]:
    foreground = ""
    palette = {}
    for line in Path(__file__).with_name("lilfrogtheme.ghostty").read_text().splitlines():
        key, _, value = line.partition("=")
        if key.strip() == "foreground":
            foreground = value.strip()
        elif key.strip() == "palette":
            index, color = value.strip().split("=", 1)
            palette[int(index)] = color.strip()
    return foreground, palette


def palette_scene() -> list[Line]:
    foreground, palette = load_theme()
    lines = [
        [],
        [Span("lilfrogtheme", bold=True), Span(" " * 36 + " @..@", 2)],
        [Span("lilfrogtheme / light", 8), Span(" " * 27 + "(----)", 2)],
        [Span(" " * 46 + "( >__< )", 2)],
        [],
        [Span("Terminal palette", bold=True)],
        [],
    ]
    for start in (0, 8):
        swatches = []
        labels = []
        hexes = []
        for index in range(start, start + 8):
            background = 0 if index in (7, 15) else None
            swatches.append(Span(" " * 9, background=index))
            labels.append(Span(f" {index:02d}      ", index, background, bold=True))
            hexes.append(Span(f" {palette[index]} ", index, background))
        lines.extend([swatches, labels, hexes, []])
    lines.extend([
        [Span("Foreground", bold=True), Span(f"  {foreground}  Readable terminal text")],
        [Span(f"ANSI 8      {palette[8]}  A comment color sample", 8)],
        [],
        [Span("Chocolate plum", 5, bold=True), Span("  ANSI 5", 5), Span(" + ANSI 13", 13)],
        [],
        [Span("DEMO / ANSI colors rendered by Rex", 8)],
        [],
    ])
    return lines


def code_scene() -> list[Line]:
    return [
        [],
        [Span("deploy.yaml", bold=True), Span("    DEMO", 8)],
        [],
        [Span("service", 4), Span(": "), Span("pond-api", 2)],
        [Span("region", 4), Span(": "), Span("eu-west", 2)],
        [Span("replicas", 4), Span(": "), Span("3", 13)],
        [Span("image", 4), Span(": "), Span("pond/api:1.4.0", 2)],
        [Span("env", 4), Span(":")],
        [Span("  LOG_LEVEL", 4), Span(": "), Span("info", 2)],
        [Span("  CACHE_URL", 4), Span(": "), Span("redis://cache:6379", 2)],
        [Span("resources", 4), Span(":")],
        [Span("  cpu", 4), Span(": "), Span("500m", 13)],
        [Span("  memory", 4), Span(": "), Span("256Mi", 13)],
        [],
        [Span("Services", bold=True), Span("       Port    Route", 8)],
        [Span("api", 2), Span("            8080    /v1")],
        [Span("worker", 6), Span("         9090    /jobs")],
        [Span("web", 5), Span("              80    /")],
        [],
        [Span("DEMO / Configuration and service data are synthetic.", 8)],
        [],
    ]


def systems_scene() -> list[Line]:
    return [
        [],
        [Span("Changes & signals", bold=True)],
        [Span("DEMO / Synthetic diff and diagnostic output", 8)],
        [],
        [Span("diff --git a/deploy.yaml b/deploy.yaml", 8)],
        [Span("--- a/deploy.yaml", 1)],
        [Span("+++ b/deploy.yaml", 2)],
        [Span("@@ -2,3 +2,3 @@", 6)],
        [Span(" region: eu-west")],
        [Span("-replicas: 2", 1)],
        [Span("+replicas: 3", 2)],
        [Span(" image: pond/api:1.4.0")],
        [],
        [Span("Sample diagnostics", bold=True)],
        [Span("ERROR", 1, bold=True), Span("    Example credential is missing", 1)],
        [Span("WARN", 3, bold=True), Span("     Example cache size is unset", 3)],
        [Span("SUCCESS", 2, bold=True), Span("  Example configuration saved", 2)],
        [],
        [Span("All messages above are illustrative.", 8)],
        [],
    ]


SCENES = {
    "palette": palette_scene,
    "code": code_scene,
    "systems": systems_scene,
}


def render_line(line: Line) -> str:
    parts = []
    for span in line:
        codes = ["0"]
        if span.bold:
            codes.append("1")
        if span.foreground is not None:
            base = 30 if span.foreground < 8 else 90
            codes.append(str(base + span.foreground % 8))
        if span.background is not None:
            base = 40 if span.background < 8 else 100
            codes.append(str(base + span.background % 8))
        parts.append(f"\033[{';'.join(codes)}m{span.text}\033[0m")
    return "".join(parts)


def main() -> None:
    parser = argparse.ArgumentParser(description="Print a static ANSI demo for Rex screenshots.")
    parser.add_argument("scene", choices=SCENES)
    args = parser.parse_args()
    lines = SCENES[args.scene]()
    width = max(sum(len(span.text) for span in line) for line in lines)
    size = shutil.get_terminal_size()
    margin = " " * max(2, (size.columns - width) // 2)
    padding = "\n" * max(0, (size.lines - len(lines)) // 2)
    sys.stdout.write("\033[2J\033[H\033[?25l" + padding)
    for line in lines:
        print(margin + render_line(line) if line else "")
    sys.stdout.write("\033[0m")


if __name__ == "__main__":
    main()
