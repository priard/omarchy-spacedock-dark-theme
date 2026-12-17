#!/usr/bin/env bash
# Validate from the repository root without changing the running desktop.
set -euo pipefail

mkdir -p build
work=$(mktemp -d "$PWD/build/check.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
intro=backgrounds/intros/1-horizon.mp4
loop=backgrounds/4-drift.mp4
still=backgrounds/1-horizon.webp

# Omarchy 4.6.1 asks ImageMagick for image statistics on every regular file.
# Give it a decoded poster so it does not try to transcode the whole loop.
mkdir -p "$work/spacedock-dark/backgrounds"
cp colors.toml shell.toml keyboard.rgb preview.png "$work/spacedock-dark"
cp backgrounds/*.webp "$work/spacedock-dark/backgrounds"
ffmpeg -v error -i "$loop" -frames:v 1 "$work/spacedock-dark/backgrounds/4-drift.png"
omarchy agent look theme "$work/spacedock-dark" --out "$PWD/build/desktop.png"

# Exercise the installed switcher and boot resolver in a temporary profile.
# Keep both the user's theme selection and the global intro toggle untouched.
[[ $(magick identify -ping -format %wx%h preview.png) == 1536x864 ]]
(
  export HOME="$work/profile" XDG_CACHE_HOME="$work/cache" OMARCHY_PATH="$work/omarchy"
  state="$HOME/.local/state/omarchy"
  mkdir -p "$HOME/.config/omarchy/themes" "$state/current" "$state/toggles" "$OMARCHY_PATH"/{bin,themes}
  ln -s "$work/spacedock-dark" "$HOME/.config/omarchy/themes/spacedock-dark"
  echo spacedock-dark > "$state/current/theme.name"
  omarchy-theme-switcher --print-rows > "$work/rows"
  cover="$XDG_CACHE_HOME/omarchy/theme-selector/previews/spacedock-dark.png"
  grep -Fq "$cover" "$work/rows"
  [[ $cover -ef "$work/spacedock-dark/preview.png" ]]

  # Model a session with Hyprland animations on, even on a headless runner.
  printf '%s\n' '#!/bin/sh' 'echo "{\"bool\":true}"' > "$OMARCHY_PATH/bin/hyprctl"
  chmod +x "$OMARCHY_PATH/bin/hyprctl"
  export PATH="$OMARCHY_PATH/bin:$PATH"
  ln -s "$PWD/$still" "$state/current/background"
  [[ $(omarchy-theme-bg-boot-intro --resolve-startup) == "$(realpath "$intro")" ]]
  touch "$state/toggles/background-intros-off"
  [[ -z $(omarchy-theme-bg-boot-intro --resolve-startup) ]]
  echo 'Picker cover and login intro settings verified'
)

# Measure the resolved palette that Omarchy sends to applications.
omarchy-theme-color --file colors.toml --all | gawk '
  function linear(hex, i, v) {
    v = strtonum("0x" substr(hex, i, 2)) / 255
    return v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ^ 2.4
  }
  function luminance(hex) {
    return 0.2126 * linear(hex, 2) + 0.7152 * linear(hex, 4) + 0.0722 * linear(hex, 6)
  }
  function check(fg, bg, minimum, ratio) {
    if (!(fg in light && bg in light)) exit 1
    ratio = (light[fg] + 0.05) / (light[bg] + 0.05)
    printf "%s over %s %.2f:1\n", fg, bg, ratio
    if (ratio < minimum) exit 1
  }
  /^\w+\s+#[0-9a-fA-F]{6}$/ {light[$1] = luminance($2)}
  END {
    check("foreground", "background", 7)
    check("selection_foreground", "selection_background", 4.5)
    split("muted accent red green yellow blue magenta cyan orange brown", roles)
    for (i in roles) check(roles[i], "background", 4.5)
  }'

for file in backgrounds/*.webp; do
  [[ $(magick identify -ping -format %wx%h "$file") == 7680x2160 ]]
  [[ $(magick identify -ping -format %wx%h "editions/16x9/${file##*/}") == 3840x2160 ]]
  [[ $(magick identify -ping -format %wx%h "editions/16x10/${file##*/}") == 3456x2160 ]]
done
[[ $(omarchy-theme-bg-boot-intro --resolve-only "$still") == "$(realpath "$intro")" ]]
[[ -z $(omarchy-theme-bg-boot-intro --resolve-only "$loop") ]]

probe() {
  local data
  data=$(ffprobe -v error -show_entries stream=codec_type,width,height,display_aspect_ratio,r_frame_rate,nb_frames \
    -of csv=p=0 "$1")
  echo "$1 $data"
  [[ $data == "$2" ]]
}
probe "$intro" 'video,5120,1440,32:9,60/1,270'
probe "$loop" 'video,3840,1080,32:9,30/1,480'

# Decode every frame. Measure the settled shot against the actual wallpaper,
# and the wrap against the largest change within the encoded cycle.
ffmpeg -xerror -v error -i "$intro" -vf "select='eq(n,269)'" -fps_mode passthrough "$work/end.png"
ffmpeg -v error -i "$work/end.png" -i "$still" -lavfi \
  "[0:v]scale=2560:720:flags=lanczos,format=yuv444p[a];[1:v]scale=2560:720:flags=lanczos,format=yuv444p[b];[a][b]ssim=stats_file=-" \
  -f null - | awk '{print; split($5,v,":"); if (v[2]+0 < 0.99) exit 1} END {if(!NR) exit 1}'

ffmpeg -xerror -v error -stream_loop 1 -i "$loop" -frames:v 481 -vf \
  "scale=1280:360,format=yuv420p,signalstats,metadata=print:key=lavfi.signalstats.YDIF:file=-" \
  -f null - | awk -F= '
    /YDIF=/ {
      if (++frame == 481) seam=$2
      else if(frame<481 && $2>peak) peak=$2
    }
    END {
      print "Mean absolute luma change at wrap",seam,"in-cycle peak",peak
      if (frame<481 || peak<=0 || seam<=0 || seam>1.5*peak) exit 1
    }'

if [[ -x build/horizon ]]; then
  build/horizon --check-framing
  build/horizon loop 1080 0 0 > "$work/start.png"
  build/horizon loop 1080 0 16 > "$work/wrap.png"
  cmp "$work/start.png" "$work/wrap.png"
fi
