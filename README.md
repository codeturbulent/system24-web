# system24-web

TUI-style custom CSS themes for **YouTube** (`youtube.com`, `m.youtube.com`) and **Instagram** (`instagram.com`), modeled after [`refact0r/system24`](https://github.com/refact0r/system24) (`https://refact0r.github.io/system24/build/system24.css`).

## Design Features

- **Monospace typography**: Uses `DM Mono` (weight `300`, `-0.05ch` letter-spacing) across UI text, inputs, metadata, and comments, plus optional `asciid` display headings (`--ascii-titles: on`).
- **system24 oklch palette**: Neutral charcoal surfaces (`--bg-4` through `--bg-1`), high-contrast monochrome text ramp (`--text-1` through `--text-5`), and `system24` purple/oklch accents (`--accent-1..5`).
- **TUI bordered panels & floating labels**: `2px` borders with smooth `--border-hover` accent transitions and floating panel labels (`nav`, `guide`, `player`, `info`, `comments`, `queue`, `post`, `profile`).
- **Zero rounding**: Sharp `0px` corners across cards, thumbnails, buttons, modals, inputs, and square profile pictures (`--round-pfp: off`).
- **Flat, zero-shadow surfaces**: Disables YouTube ambient glow (`#cinematics`) and removes drop shadows across popups, menus, and cards.
- **Desktop + Mobile support**: Covers desktop web and mobile web (`m.youtube.com`, mobile Instagram, and Instagram DMs `/direct/`).

## Repository Structure

```text
system24-web/
├── build.sh                  # Generates build/*.css and userstyles/*.user.css from src/
├── src/
│   ├── core.css              # Shared system24 tokens, fonts, scrollbars, and toggles
│   ├── youtube.css           # YouTube & m.youtube.com styling
│   └── instagram.css         # Instagram & Instagram DMs styling
├── build/
│   ├── youtube.css           # Standalone CSS (no @-moz-document wrapper)
│   └── instagram.css         # Standalone CSS (no @-moz-document wrapper)
├── userstyles/
│   ├── youtube.user.css      # Stylus UserCSS with customizable options
│   └── instagram.user.css    # Stylus UserCSS with customizable options
└── flavors/
    └── README.md             # Preset color/toggle overrides
```

## Installation

### Option 1: LiteWebApps / Plain CSS Injection

Copy the contents of [`build/youtube.css`](build/youtube.css) or [`build/instagram.css`](build/instagram.css) directly into your WebView / browser extension's Custom CSS box (or `@import` the raw file URL if your injector supports `@import`).

### Option 2: Stylus (Desktop / Firefox Android)

Install [`userstyles/youtube.user.css`](userstyles/youtube.user.css) or [`userstyles/instagram.user.css`](userstyles/instagram.user.css) in Stylus. You can customize the accent color, unrounding, square/round avatars, panel labels, and ASCII titles directly from the Stylus settings UI.

## Building

After editing files in `src/`, regenerate `build/` and `userstyles/`:

```bash
./build.sh
```
