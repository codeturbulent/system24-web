# system24-web

TUI-style `system24` custom CSS themes for **Discord**, **Instagram**, and **YouTube**, modeled after [`refact0r/system24`](https://github.com/refact0r/system24).

## Files

- [`discord.css`](discord.css) — `system24` theme for Discord
- [`instagram.css`](instagram.css) — `system24` theme for Instagram (feed, stories, profile, DMs, mobile web)
- [`youtube.css`](youtube.css) — `system24` theme for YouTube (desktop & `m.youtube.com`)

## Install

Use `@import` or paste the contents of the CSS file directly into your client / CSS injector (Vencord, BetterDiscord, LiteWebApps, Stylus, etc.):

```css
/* Discord */
@import url('https://raw.githubusercontent.com/codeturbulent/system24-web/main/discord.css');

/* Instagram */
@import url('https://raw.githubusercontent.com/codeturbulent/system24-web/main/instagram.css');

/* YouTube */
@import url('https://raw.githubusercontent.com/codeturbulent/system24-web/main/youtube.css');
```

## Customization

Edit the CSS variables at the top of each file (or override them below the `@import`):

```css
body {
    --unrounding: on;    /* on | off */
    --round-pfp: off;    /* off | on */
    --panel-labels: on;  /* on | off */
    --ascii-titles: on;  /* on | off */
}

:root {
    --accent-1: var(--purple-1);
    --accent-2: var(--purple-2);
    --accent-3: var(--purple-3);
}
```
