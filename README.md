![Spacedock Dark for Omarchy. A rocket rises over the mesas beneath a golden crescent.](docs/cover.webp)

**Spacedock Dark** is an Omarchy theme drawn from the Spacedock film. It pairs
midnight blue windows with warm amber borders, turquoise highlights and two
illustrated worlds. Start on the rings of Horizon, launch from Liftoff or leave
Drift moving in the background.

[Install](#install) · [Colors and syntax](#colors-and-syntax) · [Wallpapers](#wallpapers) · [Motion](#motion) · [Unlock](#unlock-into-horizon) · [Screensavers](#screensavers-and-about) · [Release notes](https://github.com/priard/omarchy-spacedock-dark-theme/releases/tag/v1.2.2)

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
<summary>Update an existing Git install and keep the current wallpaper</summary>

With Spacedock Dark active, pull the new files and refresh the palette.

```sh
git -C ~/.config/omarchy/themes/spacedock-dark pull --ff-only &&
  omarchy theme refresh
```

If you use an optional extra, run its install command again to update
the copy outside the theme folder.

</details>

<details>
<summary>Install manually and keep your current desktop</summary>

Download the [v1.2.2 theme archive](https://github.com/priard/omarchy-spacedock-dark-theme/releases/download/v1.2.2/spacedock-dark-1.2.2.tar.gz)
and its [SHA-256 checksum](https://github.com/priard/omarchy-spacedock-dark-theme/releases/download/v1.2.2/spacedock-dark-1.2.2.tar.gz.sha256).
Run these commands in the download directory to verify and extract the theme
into a new folder.

```sh
dest="$HOME/.config/omarchy/themes/spacedock-dark"
sha256sum -c spacedock-dark-1.2.2.tar.gz.sha256 &&
  mkdir -p "$HOME/.config/omarchy/themes" &&
  mkdir "$dest" &&
  tar -xzf spacedock-dark-1.2.2.tar.gz --strip-components=1 -C "$dest"
```

From a source checkout, you can also copy the runtime files directly.

```sh
dest="$HOME/.config/omarchy/themes/spacedock-dark"
mkdir -p "$HOME/.config/omarchy/themes"
mkdir "$dest" && cp -R colors.toml shell.toml keyboard.rgb preview.png backgrounds extras "$dest/"
```

When ready, select **Spacedock Dark** in the theme picker or run `omarchy theme set spacedock-dark`.

</details>

[Add the two-second unlock animation](#unlock-into-horizon) or [choose a screensaver](#screensavers-and-about). Both are optional.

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

## Optional extras

The base theme works on its own. Its [shell colors](shell.toml) cover the bar,
menus, launcher, notifications, password prompts and standard lock screen.
Omarchy also picks up the coral boot and login accent, cream prompt text
and [keyboard color](keyboard.rgb) on supported hardware.
Installing the theme leaves your lock design, screensaver and About logo alone.

### Unlock into Horizon

![A clock and password field fade away as the camera pulls back to reveal the rings of Horizon.](docs/unlock.webp)

**Spacedock Horizon** holds on the sunlit limb of the planet while locked.
After authentication, a silent two-second shot pulls back to the exact camera
position of [Horizon](backgrounds/1-horizon.webp). The separate 4.5-second
login intro and its global switch stay independent.

Use [Lock Explorer](https://github.com/SirJul1337/omarchy-lock-explorer)
with Qt Multimedia. If both are already running, skip the setup below.

<details>
<summary>First time using Lock Explorer?</summary>

Lock Explorer takes over the lock screen from Omarchy. Review the plugin
before enabling it. For a fresh install, run

```sh
omarchy pkg add qt6-multimedia qt6-multimedia-ffmpeg
omarchy plugin add https://github.com/SirJul1337/omarchy-lock-explorer.git --enable
```

If you added Qt Multimedia to an already running plugin, run
`omarchy restart shell` once. Tested with Lock Explorer 2.1.0.
The branding options below work without this plugin.

</details>

With **Spacedock Dark** and **Horizon** selected, add the design.

```sh
~/.config/omarchy/themes/spacedock-dark/extras/install unlock
```

Pick **Spacedock Horizon** in Lock Explorer or run

```sh
omarchy-shell lock setDesign my-spacedock-horizon
```

To preview the design before selecting it, run
`~/.config/omarchy/themes/spacedock-dark/extras/install preview unlock`.
The preview plays without locking the session. Press Escape to close it.

[32:9 lock screen](docs/unlock-wide.webp) · [Original clip](extras/lock/spacedock-horizon.mp4)

<details>
<summary>Wallpaper, theme switching and motion settings</summary>

- If you use another wallpaper, the final shot will lead back to that wallpaper.
  For a continuous view, select Horizon with
  `omarchy theme bg set ~/.local/state/omarchy/current/theme/backgrounds/1-horizon.webp`.
  Leave **Unlock video ends as your wallpaper** off to keep your chosen background.
- To remember a design for each theme, turn on **Design follows the theme**
  in Lock Explorer before selecting a design. A theme with no saved choice
  keeps the current design until you pick one for it.
- Lock Explorer handles authentication, motion preferences and playback.
  **Reduce motion** can skip the animation. The clip plays at normal speed
  with **Clip speed** set to 1×.
- The [design](extras/lock/Spacedock-Horizon.qml) uses the plugin's built-in
  clip player, clock and password field. The installer copies it and its video
  to your Omarchy `lock-designs` and `lock-videos` directories.

</details>

### Screensavers and About

![Four screensaver previews. Orbital and Liftoff above Singularity and the Spacedock wordmark.](docs/screensavers.png)

Run a preview, then install the artwork you like. Replace `orbital` with
`liftoff`, `singularity` or `spacedock` to choose another.

```sh
cd ~/.config/omarchy/themes/spacedock-dark/extras
./install preview orbital
./install screensaver orbital
```

| Artwork | Preview effect |
| --- | --- |
| [Orbital](extras/branding/orbital.txt) | Characters fly in from four sides to draw the planet and rings. |
| [Liftoff](extras/branding/liftoff.txt) | Fireworks trace a rocket under a crescent moon. |
| [Singularity](extras/branding/singularity.txt) | Characters collapse into a black hole and scatter. |
| [Spacedock](extras/branding/spacedock.txt) | Light beams sweep across the wordmark. |

The preview pairs each drawing with one effect. During idle time the
[Omarchy screensaver](https://github.com/omacom/omarchy-screensaver)
uses the selected drawing and chooses its own effects and colors.
The installer leaves idle timers and the screensaver toggle alone.

#### About logo

<p align="center">
  <img src="docs/about.webp" width="357" alt="A glint sweeps across a ringed planet, the Omarchy wordmark and a smaller Spacedock signature.">
</p>

The [About logo](extras/branding/about.txt) pairs a dotted Omarchy wordmark
with a smaller Spacedock signature between two stars. To install or update
just the logo and see it in About, run

```sh
~/.config/omarchy/themes/spacedock-dark/extras/install about
omarchy launch about
```

The [lettering archive](artwork/wordmarks) keeps five early designs and
the three-color palette behind their coral stripe.

### Install everything or undo

With Lock Explorer ready, `~/.config/omarchy/themes/spacedock-dark/extras/install all`
adds the unlock design, Orbital and the About logo. Select **Spacedock Horizon**
in Lock Explorer when you want to use it.

To remove the extras, choose a different lock design first. Run these commands
before deleting the theme directory.

```sh
cd ~/.config/omarchy/themes/spacedock-dark/extras
./install status
./install remove
```

Use `./install remove unlock`, `./install remove screensaver` or
`./install remove about` to remove one component. The plugin stays installed.

The branding options install a [theme switch hook](extras/branding-hook).
It saves the previous files under `~/.local/state/omarchy/spacedock-dark/`
and restores them when you leave Spacedock Dark. Removing both branding
options removes the hook. If you edit an active branding file, the helper
keeps it and reports where to find the saved copy.

[Artwork and verification](artwork/README.md) · [Version](VERSION) · [Changelog](CHANGELOG.md)
