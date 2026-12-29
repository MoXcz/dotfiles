# Solitude — color palette reference

Reference for building matching themes (OpenCode, terminals, editors, status bars).
There are **two related but distinct palettes** in this setup:

1. **`solitude.nvim`** — the complete dark colorscheme palette. This is the
   canonical palette for terminal/editor themes, including OpenCode.
2. **Solitude desktop theme** — the Hyprland/Omarchy theme in
   `shared/.config/themes/solitude-dark-sea/`. It shares the mood but uses a cooler,
   blue-accented palette.

When in doubt, use the `solitude.nvim` palette for an OpenCode theme so the TUI
matches Neovim and the terminal.

## Sources

| Palette | Source |
| --- | --- |
| Neovim core | `~/workspace/github.com/solitude.nvim/lua/solitude/palette.lua` |
| Neovim syntax | `~/workspace/github.com/solitude.nvim/colors/solitude.lua` |
| Neovim UI | `~/workspace/github.com/solitude.nvim/lua/solitude/highlights.lua` |
| ANSI 0–15 | `~/workspace/github.com/solitude.nvim/lua/solitude/terminal.lua` |
| Kitty export | `~/workspace/github.com/solitude.nvim/extras/solitude-dark-sea/kitty.conf` |
| Obsidian export | `~/workspace/github.com/solitude.nvim/extras/obsidian/solitude-palette.css` |
| btop | `shared/.config/themes/solitude-dark-sea/btop.theme` |
| Desktop palette | `shared/.config/themes/solitude-dark-sea/colors.json` |
| Desktop borders | `shared/.config/themes/solitude-dark-sea/hyprland.lua` |
| OpenCode theme | `shared/.config/themes/solitude-dark-sea/opencode.json` |

## Canonical palette — `solitude.nvim`

### Core colors

| Token | Hex | Role |
| --- | --- | --- |
| `bg` | `#121212` | Main background |
| `bg_subtle` | `#151515` | Recessed fields / code blocks |
| `bg_surface` | `#191919` | Raised surface, floats, popups |
| `bg_hover` | `#1d1d1d` | Hover / cursor line |
| `bg_active` | `#212121` | Active surface, statusline |
| `border` | `#323232` | Default border, selection |
| `border_focus` | `#535353` | Focused border, scrollbar thumb |
| `selection` | `#323232` | Visual selection background |
| `fg` | `#e5e5e5` | Primary text |
| `fg_soft` | `#d5d5d5` | Slightly softened text / types |
| `fg_muted` | `#b4b4b4` | Secondary text |
| `fg_secondary` | `#a7a7a7` | Tertiary text |
| `fg_dim` | `#949494` | Disabled / de-emphasized text |
| `fg_faint` | `#737373` | Comments, punctuation, line numbers |
| `white` | `#ffffff` | Peak highlight only |

### Accents

| Token | Hex | Role |
| --- | --- | --- |
| `red` | `#c95757` | Keywords, errors, emphasis, links |
| `red_muted` | `#b14242` | Darker red |
| `orange` | `#e49a44` | Numbers, constants, operators, enumeration |
| `yellow` | `#e5a72a` | Warnings, search |
| `green` | `#929d83` | Success, additions |
| `teal` | `#4a8b8b` | ANSI cyan / diagnostics info |
| `blue` | `#6991b7` | ANSI blue / cool counterpoint |
| `magenta` | `#b18bbd` | ANSI magenta |
| `sand` | `#c4b6a6` | Primary warm accent: headings, quotes, image labels |
| `string` | `#c9c3ba` | Warm-grey strings |

### Diff backgrounds

| Token | Hex | Role |
| --- | --- | --- |
| `bg_add` | `#20241d` | Added-line background |
| `bg_change` | `#24221f` | Changed-line background |
| `bg_change_text` | `#3b3730` | Changed text highlight |
| `bg_delete` | `#2b1b1b` | Deleted-line background |

## Syntax mapping

Taken from `colors/solitude.lua` and `lua/solitude/highlights.lua`.

| Syntax role | Hex | Neovim group |
| --- | --- | --- |
| Comment | `#737373` | `Comment` |
| Keyword / statement | `#c95757` | `Statement`, `Keyword` |
| Function | `#e5e5e5` | `Function` |
| Variable / identifier | `#b4b4b4` | `Identifier` |
| String | `#c9c3ba` | `String` |
| Number / constant | `#e49a44` | `Number`, `Constant` |
| Type | `#d5d5d5` | `Type` |
| Operator | `#e49a44` | `Operator` |
| Punctuation / delimiter | `#737373` | `Delimiter`, `@punctuation` |
| Error | `#c95757` | `DiagnosticError` |
| Warning | `#e5a72a` | `DiagnosticWarn` |
| Info | `#b4b4b4` | `DiagnosticInfo` |
| Hint | `#c4b6a6` | `DiagnosticHint` |
| Success / added | `#929d83` | `DiagnosticOk`, `Added` |
| Changed | `#e49a44` | `Changed` |
| Removed | `#c95757` | `Removed` |

## ANSI terminal palette

From `lua/solitude/terminal.lua`. Bright accents intentionally reuse the normal
accents; bright white is the only true bright.

| Slot | Hex | Typical role |
| --- | --- | --- |
| 0 | `#323232` | Black |
| 1 | `#c95757` | Red |
| 2 | `#929d83` | Green |
| 3 | `#e5a72a` | Yellow |
| 4 | `#6991b7` | Blue |
| 5 | `#b18bbd` | Magenta |
| 6 | `#4a8b8b` | Cyan |
| 7 | `#d5d5d5` | White |
| 8 | `#737373` | Bright black |
| 9 | `#c95757` | Bright red |
| 10 | `#929d83` | Bright green |
| 11 | `#e5a72a` | Bright yellow |
| 12 | `#6991b7` | Bright blue |
| 13 | `#b18bbd` | Bright magenta |
| 14 | `#4a8b8b` | Bright cyan |
| 15 | `#ffffff` | Bright white |

## Desktop theme palette

From `shared/.config/themes/solitude-dark-sea/colors.json`. This is a separate,
cooler palette. Use it for Hyprland, the shell, or when you want the desktop
look rather than the Neovim look.

| Token | Hex | Role |
| --- | --- | --- |
| `background` | `#101315` | Desktop background |
| `surface` | `#171b1e` | Raised surface |
| `surfaceAlt` | `#1f2428` | Higher surface |
| `border` | `#2c3338` | Border |
| `foreground` | `#cacccc` | Text |
| `muted` | `#707880` | Secondary text |
| `accent` | `#8fb4d8` | Blue accent |
| `urgent` | `#d27878` | Error / urgent |
| `success` | `#9ac27c` | Success |
| `warning` | `#e0b46a` | Warning |

Window borders (`hyprland.lua`): active gradient `#798186` → `#cacccc` at 45°;
inactive `#1e1e1e`.

### How the two palettes relate

| Role | Neovim | Desktop |
| --- | --- | --- |
| Background | `#121212` | `#101315` |
| Primary text | `#e5e5e5` | `#cacccc` |
| Warm accent | `#c4b6a6` sand | — |
| Blue accent | `#6991b7` | `#8fb4d8` |
| Error | `#c95757` | `#d27878` |
| Success | `#929d83` | `#9ac27c` |

The desktop palette is slightly cooler and lower-contrast. Do not blend the two
in one theme unless you are deliberately creating a hybrid.

## OpenCode theme mapping

The companion theme at `shared/.config/themes/solitude-dark-sea/opencode.json` uses the
`solitude.nvim` palette.

| OpenCode token | Hex | Source |
| --- | --- | --- |
| `text.base` | `#e5e5e5` | `fg` |
| `text.muted` | `#b4b4b4` | `fg_muted` |
| `text.faint` | `#737373` | `fg_faint` |
| `background.base` | `#121212` | `bg` |
| `background.raised.base` | `#191919` | `bg_surface` |
| `background.raised.high` | `#323232` | `border` |
| `background.raised.max` | `#535353` | `border_focus` |
| `background.formfield.base` | `#151515` | `bg_subtle` |
| `border.base` | `#323232` | `border` |
| `scrollbar.base` | `#535353` | `border_focus` |
| `syntax.comment` | `#737373` | `fg_faint` |
| `syntax.keyword` | `#c95757` | `red` |
| `syntax.function` | `#e5e5e5` | `fg` |
| `syntax.variable` | `#b4b4b4` | `fg_muted` |
| `syntax.string` | `#c9c3ba` | `string` |
| `syntax.number` | `#e49a44` | `orange` |
| `syntax.type` | `#d5d5d5` | `fg_soft` |
| `syntax.operator` | `#e49a44` | `orange` |
| `syntax.punctuation` | `#737373` | `fg_faint` |
| `markdown.heading` | `#c4b6a6` | `sand` |
| `markdown.link` | `#c95757` | `red` |
| `markdown.linkText` | `#e49a44` | `orange` |
| `markdown.strong` | `#c95757` | `red` |
| `markdown.emphasis` | `#c4b6a6` | `sand` |
| `text.feedback.error.base` | `#d27878` | desktop `urgent` (contrast bridge) |
| `text.feedback.warning.base` | `#e5a72a` | `yellow` |
| `text.feedback.success.base` | `#929d83` | `green` |
| `text.feedback.info.base` | `#6991b7` | `blue` |
| `diff.text.added` | `#929d83` | `green` |
| `diff.text.removed` | `#d27878` | contrast bridge |
| `diff.background.added` | `#20241d` | `bg_add` |
| `diff.background.removed` | `#2b1b1b` | `bg_delete` |

### Contrast notes

Measured against `#121212`:

| Color | Ratio | Use |
| --- | --- | --- |
| `#e5e5e5` | 14.9:1 | Primary text |
| `#d5d5d5` | 12.8:1 | Soft text |
| `#b4b4b4` | 9.0:1 | Secondary text |
| `#949494` | 6.2:1 | Disabled text |
| `#737373` | 4.0:1 | Comments, faint labels (non-essential) |
| `#c95757` | 4.5:1 | Keyword / brand red |
| `#d27878` | 6.0:1 | Error text (preferred over `#c95757`) |
| `#e49a44` | 8.0:1 | Numbers / operators |
| `#e5a72a` | 8.8:1 | Warnings |
| `#929d83` | 6.6:1 | Success |
| `#4a8b8b` | 4.8:1 | Info / cyan |
| `#6991b7` | 5.7:1 | Info / blue |
| `#c4b6a6` | 9.5:1 | Sand accent |

`#737373` is below AA for normal text; reserve it for comments, punctuation,
and de-emphasized chrome. Use `#d27878` instead of `#c95757` for error text.

## Design rules

- This file covers Dark Sea. Light Sun uses the same names; see `lua/solitude/palette.lua` in solitude.nvim.
- Coral is the signal color: keywords, errors, emphasis, links.
- Orange is for literals and operators; do not use it for general chrome.
- Sand is the warm interactive accent: headings, quotes, focus, active borders.
- Green is reserved for success and additions; it is deliberately muted.
- Blue and teal are counterpoints, not primary accents.
- Backgrounds step `#121212` → `#151515` → `#191919` → `#1d1d1d` → `#212121`.
- Borders are quiet (`#323232`) unless focused (`#535353`).
