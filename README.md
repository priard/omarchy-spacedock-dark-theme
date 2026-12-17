![Spacedock Dark for Omarchy. A rocket rises over the mesas beneath a golden crescent.](docs/cover.webp)

**Spacedock Dark** is an Omarchy theme drawn from the Spacedock film. It pairs
midnight blue windows with warm amber borders, turquoise highlights and two
illustrated worlds. Start on the rings of Horizon, launch from Liftoff or leave
Drift moving in the background.

[Install](#install) · [Colors and syntax](#colors-and-syntax) · [Wallpapers](#wallpapers) · [Motion](#motion) · [Release notes](https://github.com/priard/omarchy-spacedock-dark-theme/releases/tag/v1.1.0)

![A 32:9 desktop with Neovim, Horizon, Foot and the Spacedock plugin](docs/desktop.webp)

## Install

Tested on Omarchy 4.6.1. The installer applies the theme immediately. If you
already have a local theme named `spacedock-dark`, back up any edits first.
Omarchy replaces that directory during installation.

```sh
omarchy theme install https://github.com/priard/omarchy-spacedock-dark-theme.git
```

Press **Ctrl + Shift + Super + Space** to find **Spacedock Dark** by its
[planet cover](preview.png). If you installed v1.0.0 as `spacedock`, the new
name lets you keep both installations while you move any changes over.

The optional [Spacedock plugin](https://github.com/priard/spacedock) adds the
dock shown in the previews. The theme works on its own.

<details>
<summary>Install manually and keep your current desktop</summary>

Download the [v1.1.0 theme archive](https://github.com/priard/omarchy-spacedock-dark-theme/releases/download/v1.1.0/spacedock-dark-1.1.0.tar.gz)
and its [SHA-256 checksum](https://github.com/priard/omarchy-spacedock-dark-theme/releases/download/v1.1.0/spacedock-dark-1.1.0.tar.gz.sha256).
Run these commands in the download directory to verify and extract the theme
into a new folder.

```sh
dest="$HOME/.config/omarchy/themes/spacedock-dark"
sha256sum -c spacedock-dark-1.1.0.tar.gz.sha256 &&
  mkdir -p "$HOME/.config/omarchy/themes" &&
  mkdir "$dest" &&
  tar -xzf spacedock-dark-1.1.0.tar.gz --strip-components=1 -C "$dest"
```

From a source checkout, you can also copy the runtime files directly.

```sh
dest="$HOME/.config/omarchy/themes/spacedock-dark"
mkdir -p "$HOME/.config/omarchy/themes"
mkdir "$dest" && cp -R colors.toml preview.png backgrounds "$dest/"
```

When ready, select **Spacedock Dark** in the theme picker or run `omarchy theme set spacedock-dark`.

</details>

## Colors and syntax

![Spacedock Dark colors with ANSI slots, surface colors, focused and inactive borders and Papercraft icons](docs/palette.png)

The focused window picks up a coral-to-gold gradient from the rocket plume.
An inactive window has a translucent blue edge. The [palette](colors.toml)
gives body text **13.68:1** contrast against the terminal background and
selected text **8.78:1** against the selection.

![Neovim in Foot showing Lua syntax against the 16:9 edition of Liftoff](docs/editor.webp)

The previews use a staged desktop with the Spacedock plugin, Papercraft icons
and Neovim running Aether in Foot. Omarchy supplies the application colors.
[Preview details](artwork/README.md#desktop-previews)

## Wallpapers

The installed panoramas fill **32:9**, **21:9**, **16:9** and **16:10** screens
with a center crop. Open [the gallery](docs/index.html) locally to compare all
four frames. The rocket, crescent and full rings stay in view on the stills.

| Display | Still size | Horizon | Liftoff |
| --- | --- | --- | --- |
| 32:9 · Installed | 7680 × 2160 | [Panorama](backgrounds/1-horizon.webp) | [Panorama](backgrounds/3-liftoff.webp) |
| 16:9 | 3840 × 2160 | [Rings](editions/16x9/1-horizon.webp) | [Original composition](editions/16x9/3-liftoff.webp) |
| 16:10 | 3456 × 2160 | [Rings](editions/16x10/1-horizon.webp) | [Wider sky](editions/16x10/3-liftoff.webp) |

The two alternate Liftoff editions leave room for windows on the left. To try
the 16:10 composition from a checkout, run
`omarchy theme bg set "$PWD/editions/16x10/3-liftoff.webp"`.

## Motion

![Horizon pulls back from the planet and holds on the final wallpaper](docs/arrival.webp)

**[Horizon](backgrounds/intros/1-horizon.mp4)** opens close to the planet
and slows to a stop. At the end of the 4.5-second clip, Omarchy's wallpaper
engine hands the desktop back to the matching still. The login intro runs
once per session, after sign-in.

With Spacedock Dark active, select Horizon and enable background intros for
all themes. Hyprland animations must also be on.

```sh
omarchy theme bg set ~/.local/state/omarchy/current/theme/backgrounds/1-horizon.webp
omarchy theme bg intro enable
```

Use `omarchy theme bg intro disable` to turn login intros off again.
To replay the clip over Horizon without changing the global setting, run

```sh
owe intro --start first-frame ~/.local/state/omarchy/current/theme/backgrounds/intros/1-horizon.mp4
```

**[Drift](backgrounds/4-drift.mp4)** is a separate, silent 16-second loop.
Watch the foreground moon pass the rings as the clouds turn. Cycle through
the wallpapers with `omarchy theme bg next` or select Drift directly.

```sh
omarchy theme bg set ~/.local/state/omarchy/current/theme/backgrounds/4-drift.mp4
```

Both videos use 10-bit HEVC. Horizon runs at 5120 × 1440 and 60 fps.
Drift runs at 3840 × 1080 and 30 fps.

[Artwork and verification](artwork/README.md) · [Version](VERSION) · [Changelog](CHANGELOG.md)
