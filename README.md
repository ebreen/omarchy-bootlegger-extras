# Bootlegger Extras — Optional Plugins & Live Re-Inker

Optional interactive companion tools and Quickshell plugins (Omarchy 4.5+) for the [Bootlegger Omarchy theme](https://github.com/ebreen/omarchy-bootlegger-theme).

Kept in its own repository so the base theme stays pure color/surface/wallpaper assets.

## What's included

- **Record Crate bar deck (`ebreen.bootlegger`)** — Nonagon mark + active pressing pill in the top bar. Left-click opens a 10-show visual cover-art crate that **dynamically re-inks your entire desktop** (palette, animated Hyprland border gradient, terminals, GTK, wallpaper, and shader) to match whichever live show you press. Right-click shuffles; middle-click cycles next.
- **Liquid-Light overhead projector (`ebreen.bootlegger-stage`)** — GPU-budgeted translucent GLSL oil-plate caustic shader layered gently over the gatefold wallpaper (3/4-res cached layer, 20 fps monotonic phase clock, pauses automatically on fullscreen/idle, completely inert in any other theme) plus a brief vinyl obi-strip pressing stamp on stop switches.
- **CLI switcher (`bootlegger-switch`)** — `bootlegger-switch berlin-25`, `--next`, `--prev`, `--random`, `--list`.

| Full Vinyl Gatefold + Liquid Lights | Record Crate Bar Popup | Live Re-Inking (`berlin-25`) |
|---|---|---|
| ![Bootlegger Gatefold Stage](screenshots/stage.webp) | ![Bootlegger Record Crate](screenshots/crate.webp) | ![Bootlegger Berlin '25](screenshots/berlin.webp) |

## Install

First install the base theme:

```bash
omarchy theme install https://github.com/ebreen/omarchy-bootlegger-theme
```

Then clone and run the companion installer:

```bash
git clone https://github.com/ebreen/omarchy-bootlegger-extras.git
cd omarchy-bootlegger-extras
./install.sh
omarchy theme set bootlegger
omarchy restart shell
```

## Controls

- **Bar deck:** Left-click to browse all 10 live pressings, right-click to shuffle, middle-click for next.
- **CLI:** `bootlegger-switch --list` · `bootlegger-switch berlin-25` · `bootlegger-switch --random`
- **Stage IPC:** `omarchy-shell bootlegger status|toggle|pause|resume|pulse|stamp`
- **Crate IPC:** `omarchy-shell bootlegger-crate toggle|status`

## Uninstall

```bash
./install.sh --remove
```

Switching away to any other theme (`omarchy theme set <name>`) automatically restores your previous bar layout and GTK config, and makes `ebreen.bootlegger-stage` completely inert.

## License & Artwork

MIT License (see [LICENSE](LICENSE)). Live cover thumbnails come from the [King Gizzard & The Lizard Wizard Official Bootlegger](https://kinggizzardandthelizardwizard.com/bootlegger) program (artwork by Jason Galea, Amy Jean, and Ernie Houk).
