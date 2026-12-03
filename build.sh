#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$ROOT_DIR/src"
BUILD_DIR="$ROOT_DIR/build"
USERSTYLE_DIR="$ROOT_DIR/userstyles"

mkdir -p "$BUILD_DIR" "$USERSTYLE_DIR"

build_standalone() {
    local name="$1"
    local out="$BUILD_DIR/$name.css"
    {
        printf '/* system24-web :: %s.css (standalone build) */\n' "$name"
        printf '/* Modeled after https://refact0r.github.io/system24/build/system24.css */\n\n'
        cat "$SRC_DIR/core.css"
        printf '\n'
        cat "$SRC_DIR/$name.css"
    } > "$out"
    printf 'Built %s\n' "$out"
}

build_userstyle() {
    local name="$1"
    local title="$2"
    local domains="$3"
    local out="$USERSTYLE_DIR/$name.user.css"

    # Separate @import/@font-face/@property top-level statements from rules
    local imports_and_atrules
    imports_and_atrules="$(grep -E '^@import ' "$SRC_DIR/core.css" || true)"

    local core_body
    core_body="$(grep -vE '^@import ' "$SRC_DIR/core.css")"

    {
        cat <<EOF
/* ==UserStyle==
@name           system24 $title
@namespace      github.com/system24-web
@version        1.0.0
@description    TUI-inspired system24 theme for $title (modeled after refact0r/system24)
@author         system24-web
@license        MIT
@preprocessor   default

@var select s24Accent "Accent Color" {
    "purple:Purple (Default)*": "var(--purple-2)",
    "blue:Blue": "var(--blue-2)",
    "green:Green": "var(--green-2)",
    "red:Red": "var(--red-2)",
    "yellow:Yellow": "var(--yellow-2)"
}
@var select s24Unrounding "Unrounding (0px corners)" ["on*", "off"]
@var select s24RoundPfp "Round Profile Pictures" ["off*", "on"]
@var select s24PanelLabels "Panel Labels" ["on*", "off"]
@var select s24AsciiTitles "ASCII Titles (asciid font)" ["on*", "off"]
==/UserStyle== */

$imports_and_atrules

@-moz-document $domains {
$core_body

    :root {
        --accent-2: var(--s24Accent, var(--purple-2));
        --accent-1: color-mix(in oklch, var(--accent-2) 85%, white);
        --accent-3: color-mix(in oklch, var(--accent-2) 85%, black);
    }

    body {
        --unrounding: var(--s24Unrounding, on);
        --round-pfp: var(--s24RoundPfp, off);
        --panel-labels: var(--s24PanelLabels, on);
        --ascii-titles: var(--s24AsciiTitles, on);
    }

$(cat "$SRC_DIR/$name.css")
}
EOF
    } > "$out"
    printf 'Built %s\n' "$out"
}

build_standalone "youtube"
build_standalone "instagram"

build_userstyle "youtube" "YouTube" 'domain("youtube.com"), domain("m.youtube.com")'
build_userstyle "instagram" "Instagram" 'domain("instagram.com")'
