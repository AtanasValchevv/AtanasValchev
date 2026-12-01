#!/usr/bin/env bash
# Typeset a 4:5 static ad onto a text-free plate (runs in the Higgsfield sandbox: ImageMagick + fonts).
# Usage: compose_static.sh <plate-url-or-path> <layout.tsv> <out.png>
# layout.tsv lines:  <font> <size_px> <hex_colour> <opacity_0-1> <align: left|center> <x_px> <baseline_y_px> <text...>
#   font: serif | serif-italic | serif-bold-italic | sans | sans-light | rule (draws a hairline: text field = width in px)
# Canvas: 1080x1350 (plate is scaled to cover and center-cropped).
set -euo pipefail
PLATE=$1; LAYOUT=$2; OUT=$3
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
F="$HOME/.fonts"; mkdir -p "$F"
get() { [ -s "$F/$1" ] || curl -sfL -o "$F/$1" "$2" || true; }
get Fraunces.ttf "https://github.com/google/fonts/raw/main/ofl/fraunces/Fraunces%5BSOFT%2CWONK%2Copsz%2Cwght%5D.ttf"
get Fraunces-Italic.ttf "https://github.com/google/fonts/raw/main/ofl/fraunces/Fraunces-Italic%5BSOFT%2CWONK%2Copsz%2Cwght%5D.ttf"
get Inter.ttf "https://github.com/google/fonts/raw/main/ofl/inter/Inter%5Bopsz%2Cwght%5D.ttf"
SANS=$F/Inter.ttf; [ -s "$SANS" ] || SANS=$(fc-match -f '%{file}' 'Montserrat')
SERIF=$F/Fraunces.ttf; [ -s "$SERIF" ] || SERIF=$(fc-match -f '%{file}' 'DejaVu Serif')
SERIF_I=$F/Fraunces-Italic.ttf; [ -s "$SERIF_I" ] || SERIF_I=$SERIF
LIGHT=$(fc-match -f '%{file}' 'Montserrat:style=Light' 2>/dev/null || echo "$SANS")
if [[ "$PLATE" == http* ]]; then curl -sfL -o "$WORK/plate" "$PLATE"; else cp "$PLATE" "$WORK/plate"; fi
convert "$WORK/plate" -resize 1080x1350^ -gravity center -extent 1080x1350 +repage "$WORK/canvas.png"
while read -r font size col op align x y text; do
  [ -z "${font:-}" ] && continue; case "$font" in \#*) continue;; esac
  if [ "$font" = rule ]; then
    convert "$WORK/canvas.png" -fill "#${col}" -draw "fill-opacity $op rectangle $x,$y $((x+text)),$((y+1))" "$WORK/canvas.png"; continue
  fi
  case "$font" in serif) ff=$SERIF;; serif-italic|serif-bold-italic) ff=$SERIF_I;; sans-light) ff=$LIGHT;; *) ff=$SANS;; esac
  kern=0; [ "$font" = sans-light ] && kern=$((size/3))
  # render the line to its own layer so we can align left/center on the baseline
  convert -background none -font "$ff" -pointsize "$size" -kerning $kern -fill "#${col}" label:"$text" -channel A -evaluate multiply "$op" +channel "$WORK/t.png"
  w=$(identify -format %w "$WORK/t.png"); h=$(identify -format %h "$WORK/t.png")
  top=$((y - h*78/100))
  [ "$align" = center ] && x=$(( (1080 - w) / 2 ))
  composite -geometry +${x}+${top} "$WORK/t.png" "$WORK/canvas.png" "$WORK/canvas.png"
done < "$LAYOUT"
convert "$WORK/canvas.png" -colorspace sRGB -strip "$OUT"
identify -format "%w x %h\n" "$OUT"
