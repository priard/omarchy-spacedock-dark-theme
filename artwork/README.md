# Original artwork

- `night.png` is the clean launch illustration shown as Liftoff in the Spacedock demo.
- `orbit.h` contains the original planet, ring and nebula renderer and the star field.
- `orbit.cpp` shows how the layers were composed for Horizon in the demo.

To recreate the reference render with Qt 6 Gui, GCC and OpenMP, run these
commands from the project root.

```sh
mkdir -p build/original/home/Orion
g++ -std=c++20 -O3 -fopenmp -fPIC artwork/orbit.cpp -o build/original/orbit $(pkg-config --cflags --libs Qt6Gui Qt6Core)
(cd build/original && ./orbit)
```

## Theme renders

The theme ships its palette, shell colors, keyboard accent, picker artwork,
backgrounds and optional extras. All commands below run from the project root.

- `horizon.cpp` uses the film's noise and colour functions from `orbit.h`.
  It projects a repeating cloud texture onto the sphere and integrates ring
  opacity over each pixel. The still and the intro use the same camera at
  rest. Drift samples a full cycle on the half-open interval [0, 16).
  The two-second unlock starts at rest with space for the clock above
  the planet. Its camera reaches the Horizon pose at 1.94 seconds.
- Liftoff uses `liftoff-wide.png` for the panorama and the original `night.png`
  for 16:9. After upscaling and framing, `liftoff.cpp` blends in the detailed
  launch and tracking station artwork from `liftoff/`. It matches the sky
  gradients and applies fine monochrome grain at the final pixel size.
  The 16:10 edition comes from the full-height panorama before WebP encoding.
  Its framing places the rocket about 73% across the screen.
  Horizon is rendered at output size and uses its own texture.

Rebuilding uses GCC, Qt 6 Gui, OpenMP, ImageMagick and FFmpeg with libx264, libx265
and HEVC NVENC. For the paintings, place
[realesrgan-ncnn-vulkan](https://github.com/xinntao/Real-ESRGAN/releases/tag/v0.2.5.0)
and its bundled models together and put the executable on PATH or set
`REALESRGAN` to its absolute path. Intermediate images stay in `build/scale/`.

```sh
artwork/render.sh paintings
artwork/render.sh stills
artwork/render.sh intro
artwork/render.sh loop
artwork/render.sh unlock
artwork/check.sh
artwork/check-extras.sh
```

Running `artwork/render.sh` without arguments rebuilds all five targets.
For a lighter print, use `GRAIN=0.75 artwork/render.sh paintings`. The default
is 1.0. Setting it to 0 keeps the painted texture without the final grain pass.

The check uses Omarchy 4.6.1, GNU Awk, ImageMagick and FFmpeg. The Omarchy preview
treats every top-level file as an image, so the check gives it a temporary
copy with a decoded poster for Drift. The checks cover resolved text contrast,
the picker cover, the still sizes, both MP4 files, the startup resolver with
intros on and off, the final frame and the loop boundary. If the renderer
is built, it compares the uncompressed
frames at 0 and 16 seconds and checks the projected edges of the rings and
near moon against the 16:10 crop at every frame of Drift.
The desktop preview is saved to `build/desktop.png`.

The extras check stages the theme with Omarchy in a temporary home. It
decodes the unlock, compares its last frame with Horizon, renders each
screensaver headlessly and checks that Omarchy can animate the About logo
in 43 columns. It exercises installation, rollback and theme switching
using a stand-in for Lock Explorer IPC to keep the current
session untouched. Run it on Omarchy with Qt Multimedia installed.

## Desktop previews

The [gallery](../docs/index.html) opens locally without a server. The two
desktop images use a temporary headless Sway session with Foot, Neovim,
Aether and JetBrains Mono. Omarchy generated the application colors from
this theme. The window placement, borders, status line and terminal output
were staged. The [Spacedock plugin](https://github.com/priard/spacedock)
0.13.1 renders the dock with eight sample workspaces and simulated devices.

The unlock preview pairs a capture of Lock Explorer 2.1.0 in a headless
Sway session with the actual clip and still, including the 250 ms fade
of the clock and password field. No credentials were entered. The four
screensaver images are center crops of live Omarchy screensaver effects.

The [theme picker cover](../preview.png) uses a separate camera for Horizon.
Omarchy 4.6.1 crops the 1536 × 864 preview into a slanted 768 × 475 card.
The title, rings and dock sit inside that crop. Keep the cover at the theme
root so it stays out of the wallpaper rotation.

The [cover](../docs/cover.webp) uses the 16:9 Liftoff illustration and the
three-stripe mark from the film. The [palette](../docs/palette.png) follows
Foot's ANSI order. Its application icons use Omarchy's Papercraft set.
The recolored Neovim mark is by Jason Long
([CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)).
The footprint in the recolored Foot icon is by Lennard Hofmann
([CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)).

## Release archive

The archive contains the theme and optional extras. From the
repository root, build it from the annotated tag matching `VERSION`.

```sh
version=$(cat VERSION)
mkdir -p build/releases
git archive --prefix=spacedock-dark/ --format=tar.gz \
  -o "build/releases/spacedock-dark-$version.tar.gz" "v$version" -- \
  colors.toml shell.toml keyboard.rgb preview.png backgrounds extras
(cd build/releases && sha256sum "spacedock-dark-$version.tar.gz" >"spacedock-dark-$version.tar.gz.sha256")
```
