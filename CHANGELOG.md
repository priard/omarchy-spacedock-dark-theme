# Changelog

Spacedock uses semantic versioning. The version in [VERSION](VERSION)
matches the Git tag without its leading `v`.

## 1.2.2 — 2026-12-17

- Set **Spacedock** between two stars beneath **Omarchy** in About.
  The animated logo still fits the same 43 columns and 23 rows.
- Saved the [early lettering studies](artwork/wordmarks) and their
  three-color palette separately from the installed theme.

## 1.2.1 — 2026-12-17

- Added the Omarchy wordmark beneath the ringed planet in About.
  The logo keeps its 43-column width and uses Omarchy's native highlight.
- After updating the theme, run `~/.config/omarchy/themes/spacedock-dark/extras/install about`
  to refresh just the logo.

## 1.2.0 — 2026-12-17

- Added **Spacedock Horizon** for Lock Explorer. A two-second silent
  animation starts on the planet's sunlit edge and lands on the Horizon still.
  The existing login intro keeps its original timing.
- Added four optional screensaver drawings, a planet logo for About and
  a reversible theme switch hook that restores the previous branding.
- Styled the bar, menus, launcher, notifications, password prompts and
  lock field. Supported keyboards pick up the coral login accent.
- Added [unlock and screensaver previews](docs/index.html) and tests
  for the animation, native theme staging and extras installer.

## 1.1.0 — 2026-12-17

- Renamed the theme to **Spacedock Dark**. New installs use `spacedock-dark`.
  Existing `spacedock` installations keep their settings and wallpapers.
- Added a [theme picker cover](preview.png) with the Horizon planet,
  palette samples and the Spacedock dock.
- Rebuilt the desktop previews with eight populated workspaces, folded app
  stacks, running indicators, a folder, Tailscale and Trash.
- Added checks for the picker artwork and the login intro with global
  playback enabled and disabled. The Horizon clip and still are unchanged.

## 1.0.0 — 2026-12-17

First release of Spacedock Omarchy Theme, tested on Omarchy 4.6.1.

### Desktop

- Midnight blue surfaces, turquoise highlights and a coral-to-gold focus border.
- A full 16-color terminal palette with matching selection and syntax colors.
- A local gallery with the optional Spacedock plugin, Papercraft icons and
  previews of the four supported screen shapes.

### Artwork

- **Horizon** pairs a 7680 × 2160 panorama with a 4.5-second login intro.
- **Liftoff** adds fine film grain to the rocket, crescent and tracking station.
  The 16:9 and 16:10 editions use separate compositions.
- **Drift** loops for 16 seconds. The near moon and outer rings stay in the
  frame throughout the cycle, down to a 16:10 center crop.
- Both stills are available at 7680 × 2160, 3840 × 2160 and 3456 × 2160.
