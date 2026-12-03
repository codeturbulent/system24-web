# system24-web Flavors & Overrides

Paste any of the CSS blocks below **after** importing `build/youtube.css` or `build/instagram.css` (or at the bottom of your custom CSS box) to customize colors or toggle features.

## Feature Toggles

```css
body {
    --unrounding: on;    /* on | off */
    --round-pfp: off;    /* off | on */
    --panel-labels: on;  /* on | off */
    --ascii-titles: on;  /* on | off */
}
```

## Color Presets

### Catppuccin Mocha (Mauve)

```css
:root {
    --bg-4: #1e1e2e;
    --bg-3: #181825;
    --bg-2: #313244;
    --bg-1: #45475a;
    --text-1: #cdd6f4;
    --text-2: #bac2de;
    --text-3: #a6adc8;
    --text-4: #6c7086;
    --accent-1: #cba6f7;
    --accent-2: #cba6f7;
    --accent-3: #b4befe;
    --s24-bg-4-rgb: 30, 30, 46;
    --s24-bg-3-rgb: 24, 24, 37;
    --s24-bg-2-rgb: 49, 50, 68;
    --s24-bg-1-rgb: 69, 71, 90;
    --s24-text-1-rgb: 205, 214, 244;
    --s24-text-4-rgb: 108, 112, 134;
    --s24-accent-rgb: 203, 166, 247;
}
```

### Tokyo Night

```css
:root {
    --bg-4: #1a1b26;
    --bg-3: #16161e;
    --bg-2: #24283b;
    --bg-1: #292e42;
    --text-1: #c0caf5;
    --text-2: #a9b1d6;
    --text-3: #9aa5ce;
    --text-4: #565f89;
    --accent-1: #7aa2f7;
    --accent-2: #7aa2f7;
    --accent-3: #7dcfff;
    --s24-bg-4-rgb: 26, 27, 38;
    --s24-bg-3-rgb: 22, 22, 30;
    --s24-bg-2-rgb: 36, 40, 59;
    --s24-bg-1-rgb: 41, 46, 66;
    --s24-text-1-rgb: 192, 202, 245;
    --s24-text-4-rgb: 86, 95, 137;
    --s24-accent-rgb: 122, 162, 247;
}
```

### CRT Terminal Green

```css
:root {
    --bg-4: #0d110e;
    --bg-3: #121814;
    --bg-2: #19221c;
    --bg-1: #223026;
    --accent-1: var(--green-1);
    --accent-2: var(--green-2);
    --accent-3: var(--green-3);
    --s24-bg-4-rgb: 13, 17, 14;
    --s24-bg-3-rgb: 18, 24, 20;
    --s24-bg-2-rgb: 25, 34, 28;
    --s24-bg-1-rgb: 34, 48, 38;
    --s24-accent-rgb: 59, 182, 147;
}
```
