#!/usr/bin/env bash
# Run in a disposable HOME. No IPC to the running desktop, lock or greeter.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home with spaces" XDG_RUNTIME_DIR="$tmp/run" XDG_CACHE_HOME="$tmp/cache"
export XDG_CONFIG_HOME="$HOME/.config" XDG_DATA_HOME="$HOME/.local/share" XDG_STATE_HOME="$HOME/.local/state"
export OMARCHY_PATH=/usr/share/omarchy OMARCHY_THEME_HEADLESS=1
unset SWAYSOCK DISPLAY WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE DBUS_SESSION_BUS_ADDRESS
export PATH="$tmp/bin:$PATH"
config=$XDG_CONFIG_HOME/omarchy
current=$XDG_STATE_HOME/omarchy/current
theme=$config/themes/spacedock-dark
mkdir -p "$tmp/bin" "$XDG_RUNTIME_DIR" "$theme/.git" "$current" "$config/branding"
cp -R colors.toml shell.toml keyboard.rgb preview.png backgrounds extras "$theme/"
omarchy-theme-set spacedock-dark
for file in shell.toml keyboard.rgb colors.toml extras/lock/spacedock-horizon.mp4; do
  cmp "$file" "$current/theme/$file"
done
test ! -e "$config/lock-designs"
test ! -e "$config/hooks/theme-set.d/spacedock-dark-branding"
test ! -e "$config/branding/about.txt"
echo "Verified native shell, keyboard and inactive extras"

video=extras/lock/spacedock-horizon.mp4
[[ $(ffprobe -v error -show_entries stream=codec_type,width,height,display_aspect_ratio,r_frame_rate,nb_frames \
  -of csv=p=0 "$video") == 'video,3840,1080,32:9,60/1,120' ]]
ffmpeg -v error -xerror -i "$video" -vf "select='eq(n,119)'" -fps_mode passthrough "$tmp/end.png"
ffmpeg -v error -i "$tmp/end.png" -i backgrounds/1-horizon.webp -lavfi \
  "[0:v]scale=2560:720:flags=lanczos,format=yuv444p[a];[1:v]scale=2560:720:flags=lanczos,format=yuv444p[b];[a][b]ssim=stats_file=-" \
  -f null - | awk '{print; split($5,v,":"); if (v[2]+0 < 0.99) exit 1} END {if(!NR) exit 1}'
if [[ -x build/horizon ]]; then
  build/horizon unlock 540 0 1.98 > "$tmp/unlock.png"
  build/horizon intro 540 0 4.5 > "$tmp/still.png"
  cmp "$tmp/unlock.png" "$tmp/still.png"
fi

# Use the actual screensaver renderer, without mapping a surface.
cat > "$tmp/bin/omarchy-launch-screensaver" <<'STUB'
#!/usr/bin/env bash
exec /usr/lib/omarchy-screensaver/omarchy-screensaver --headless --frames 200 --cols 80 --rows 24 --seed 19 "$@"
STUB
cat > "$tmp/bin/omarchy-shell" <<'STUB'
#!/usr/bin/env bash
[[ $1 == lock ]] || exit 1
case "$2" in
  design) echo "${DESIGN:-tracking}" ;;
  rescanDesigns) echo ok ;;
  designs) echo '[{"id":"my-spacedock-horizon"}]' ;;
  *) exit 1 ;;
esac
STUB
chmod +x "$tmp/bin/"*
for name in orbital liftoff singularity spacedock; do
  "$theme/extras/install" preview "$name" | grep 'frames=200'
done

run() { "$theme/extras/install" "$@"; }
reject() { if run "$@" >"$tmp/rejection" 2>&1; then echo "Unexpected success: $*" >&2; exit 1; fi; }
switch() { echo "$1" > "$current/theme.name"; omarchy-hook theme-set "$1"; }
plugin=$config/plugins/io.github.sirjul1337.lock-explorer
design=$config/lock-designs/Spacedock-Horizon.qml
clip=$config/lock-videos/spacedock-horizon.mp4
about=$config/branding/about.txt
saver=$config/branding/screensaver.txt
hook=$config/hooks/theme-set.d/spacedock-dark-branding
reject unlock
reject screensaver bogus
reject remove typo
mkdir -p "$plugin/designs" "$config/lock-designs" "$(dirname "$hook")"
touch "$plugin/designs/ClipDesign.qml"
echo unrelated > "$design"
reject all
[[ $(cat "$design") == unrelated && ! -e $clip ]]
rm "$design"
echo other > "$hook"
reject all
[[ $(cat "$hook") == other && ! -e $clip ]]
rm "$hook"
ln -s "$tmp/other" "$saver"
reject screensaver
[[ -L $saver && ! -e $tmp/other ]]
rm "$saver"

echo original > "$about"
run all
run all
cmp "$clip" "$video"
cmp "$design" extras/lock/Spacedock-Horizon.qml
cmp "$about" extras/branding/about.txt
# Omarchy skips the highlight if a glyph occupies more than one cell.
(
  export LC_ALL=C.UTF-8
  source omarchy-branding-about-animation
  sheen_build "$about" 3 3 "${ESC}[32m" 43
  (( SHEEN_ROWS <= 26 && ${#SHEEN_FRAMES[@]} > 1 ))
)
echo "Verified the About logo fits and animates in 43 columns"
cmp "$saver" extras/branding/orbital.txt
DESIGN=my-spacedock-horizon reject remove
test -e "$design"
run screensaver liftoff
cmp "$saver" extras/branding/liftoff.txt
switch other
[[ $(cat "$about") == original && ! -e $saver ]]
echo outside > "$saver"
run screensaver singularity
[[ $(cat "$saver") == outside ]]
switch spacedock-dark
cmp "$saver" extras/branding/singularity.txt
run remove about
[[ $(cat "$about") == original && -e $hook ]]
echo edited > "$saver"
reject remove
[[ $(cat "$saver") == edited && -e $design ]]
cp extras/branding/singularity.txt "$saver"
run remove
[[ $(cat "$saver") == outside && ! -e $design && ! -e $clip && ! -e $hook ]]
run remove
echo "Verified all four animations, repeated installs, theme changes, collision checks and removal"
