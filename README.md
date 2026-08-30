# omarchy-beach-theme

A beach theme for [Omarchy](https://omarchy.org): warm dark blues, a soft Hyprland
gradient border, and — the fun part — **real Liquid Glass** on the shell surfaces
(bar, widget panels, menu, notifications, OSD, launcher) via the
[hyprglass](https://github.com/hyprnux/hyprglass) compositor plugin. Not just
QML alpha fills: actual compositor-side frosted glass.

![Theme preview](preview.png)

*Preview background: [Lorem Picsum](https://picsum.photos/seed/omarchy-beach-preview/3440/1440)
(Unsplash License). Real desktop screenshot — no mockups.*

> **Disclosure:** This theme (config, docs and the upstream bug reports linked
> below) was produced by an AI agent — model **Qwen3.8-Flash-Next-NVFP4** — during
> a relaxed vibe-coding afternoon with the repo owner, who claims zero formal
> qualification on compositor internals. Everything was verified on real hardware
> (Hyprland 0.56.2, hyprglass v0.7.0, AMD Radeon 890M, Mesa 26.2.1/GLES 3.2),
> but treat it as a community theme, not an official one.

## Requirements

| Dependency | Why | Notes |
|---|---|---|
| Omarchy **≥ 4.0.0** | any recent version works — but see the template note below | The glass config ships as `themed/hyprland.lua.tpl`. Theme-shipped `themed/` templates only render on **≥ 4.0.1**, and even then re-staging (e.g. the background switcher) can rewrite the generated `hyprland.lua`. The bulletproof route on **every** version: install the template as a *user* template — see Install. |
| [hyprglass](https://github.com/hyprnux/hyprglass) | the actual glass effect | `sudo hyprpm add https://github.com/hyprnux/hyprglass && hyprpm enable hyprglass`, then reboot Hyprland |
| [glass-bar-omarchy](https://github.com/Pmacdon15/glass-bar-omarchy) | bar glass + gradient bar background | Omarchy shell plugin; install per its README |
| `Yaru-blue` icon theme | `icons.theme` references it | or edit `icons.theme` to any installed icon theme |

## Install

```
omarchy theme install https://github.com/madprofosser/omarchy-beach-theme
```

…or via the Omarchy menu: **Install → Style → Theme**. Then select **beach** under
**Style → Theme**.

**Then install the glass template as a user template (recommended on every
Omarchy version):**

```bash
mkdir -p ~/.config/omarchy/themed
cp ~/.config/omarchy/themes/beach/themed/hyprland.lua.tpl ~/.config/omarchy/themed/
```

User templates render on **every** theme/background switch and always win over
the built-in defaults, so the glass config survives re-staging. `{{ }}`
placeholders are filled automatically from the theme's `colors.toml`.

Verify the glass config is live:

```bash
hyprctl getoption plugin:hyprglass:layers:enabled   # → int: 1, set: true
hyprctl getoption plugin:hyprglass:default_preset   # → str: beachglass, set: true
```

> ⚠️ Omarchy deliberately drops `.lua` files when installing themes from a repo.
> That's fine here: the glass configuration is shipped as `themed/hyprland.lua.tpl`
> and is rendered onto your system on every theme switch (Omarchy ≥ 4.0.1). The
> `hyprland.lua` in this repo serves manual installs and as documentation.

## Gotchas we hit so you don't have to

- **`decoration:blur:new_optimizations` must be `false`.** Its default (`true`)
  makes Hyprland's blur cache swallow hyprglass on static surfaces — glass is then
  only visible while dragging windows. The theme's template sets this. If your own
  `~/.config/hypr/looknfeel.lua` (which loads *after* the theme) sets it to `true`,
  the glass silently dies.
- **Config keys: nested tables only.** `hl.config()` silently ignores flat
  dot-notation keys on Hyprland 0.56.x — including those emitted by hyprglass' own
  `hg.config()` helper. This theme writes the nested form. Details and workaround:
  [hyprnux/hyprglass#71](https://github.com/hyprnux/hyprglass/issues/71).
- **Bar glass needs `bar.transparent = false`** in your `~/.config/omarchy/shell.json`
  (user level). The glass-bar fork draws a hard-coded 0.6-alpha background which
  serves as hyprglass' alpha mask; a fully transparent bar gives the plugin
  nothing to mask.
- A leftover `plugin:hyprglass` block in a user-level config silently overrides
  the theme. The theme guards everything with `if hl.plugin.hyprglass`, so it
  degrades gracefully to plain (non-glass) rendering when the plugin is absent.
- **Re-staging overwrites the generated `hyprland.lua`.** Theme switches *and*
  background-switcher runs re-stage the theme and let the template renderer
  rewrite `hyprland.lua` — without the user-template install above you can wake
  up to a dead glass effect after someone picked a new wallpaper. The
  two-line verify command above tells you in a second whether glass is alive.

## Backgrounds

Wallpapers are **not bundled** in this repo — every image on Wallhaven remains the
property of its original creator, so we link to the source pages instead of
redistributing. Grab any of the originals the theme was developed with and drop
them into `~/.config/omarchy/themes/beach/backgrounds/`:

| ID | Source | Uploader |
|---|---|---|
| 0w8ogx | https://wallhaven.cc/w/0w8ogx | @brutalnova |
| 42yzm6 | https://wallhaven.cc/w/42yzm6 | (uploader deleted) |
| 45rpo3 | https://wallhaven.cc/w/45rpo3 | @tnt7000 |
| 45w7x8 | https://wallhaven.cc/w/45w7x8 | (uploader deleted) |
| 4ygdgd | https://wallhaven.cc/w/4ygdgd | @bas123 |
| 5wmy21 | https://wallhaven.cc/w/5wmy21 | @vexel78 |
| 6opz17 | https://wallhaven.cc/w/6opz17 | (uploader deleted) |
| k9yyzq | https://wallhaven.cc/w/k9yyzq | @phr34k |
| nk6397 | https://wallhaven.cc/w/nk6397 | @Javalonte |
| ymq72k | https://wallhaven.cc/w/ymq72k | @mrwalrus |
| zxo6yy | https://wallhaven.cc/w/zxo6yy | @microcosmos |

All eleven verified against the Wallhaven API on 2026-08-29 (IDs live, resolutions
match the originals). Downloading and further use is at your own responsibility —
check each wallpaper's page for the original artist and any copyright flags.

## Credits

- [Omarchy](https://omarchy.org) / DHH — the distro and theme framework
- [hyprnux/hyprglass](https://github.com/hyprnux/hyprglass) — the compositor plugin doing the real work
- [shoxjaxon-atabayev/omarchy-velora-liquid-glass](https://github.com/shoxjaxon-atabayev/omarchy-velora-liquid-glass) — the blueprint that proved the `themed/`-template distribution trick and the `new_optimizations=false` finding
- [Pmacdon15/glass-bar-omarchy](https://github.com/Pmacdon15/glass-bar-omarchy) — gradient glass bar

## License

MIT © Alexander Günthör
