#!/usr/bin/env bash
# Rough-cut assembler for 9:16 ads (picture + supers, no music).
# Runs in the Higgsfield sandbox (ffmpeg, ImageMagick, curl available).
#
# Usage: assemble_cut.sh <shots.tsv> <supers.tsv> <out.mp4>
#   shots.tsv  : one line per shot, in order:  <url-or-path> <in_s> <out_s> [grade]
#                grade (optional) = ffmpeg eq/colortemperature filter string, e.g. "eq=brightness=-0.03"
#                a .png/.jpg source is held as a still for (out_s - in_s) seconds with a 2% push-in
#   supers.tsv : one line per text card:  <start_s> <end_s> <y_px> <size_px> <font: sans|serif|mark> <text...>
# Output: 1080x1920, 24 fps, H.264, silent (music is added in CapCut from a licensed library).
set -euo pipefail
SHOTS=$1; SUPERS=$2; OUT=$3
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT
FONT_SANS=$(fc-match -f '%{file}' 'Montserrat:style=Regular' 2>/dev/null || true)
FONT_MARK=$(fc-match -f '%{file}' 'Montserrat:style=Light' 2>/dev/null || echo "$FONT_SANS")
FONT_SERIF="$HOME/.fonts/Fraunces.ttf"
if [ ! -s "$FONT_SERIF" ]; then
  mkdir -p "$HOME/.fonts"
  curl -sfL -o "$FONT_SERIF" "https://github.com/google/fonts/raw/main/ofl/fraunces/Fraunces%5BSOFT%2CWONK%2Copsz%2Cwght%5D.ttf" \
    || FONT_SERIF=$(fc-match -f '%{file}' 'DejaVu Serif')
fi
BASE="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=24,setsar=1,format=yuv420p"
i=0; : > "$WORK/list.txt"
while read -r src in out grade; do
  [ -z "${src:-}" ] && continue; case "$src" in \#*) continue;; esac
  i=$((i+1)); f="$WORK/src_$i"; seg="$WORK/seg_$i.mp4"
  if [[ "$src" == http* ]]; then curl -sfL -o "$f" "$src"; else cp "$src" "$f"; fi
  dur=$(python3 -c "print(round($out-$in,3))")
  g=${grade:-null}
  case "${src,,}" in *.png|*.jpg|*.jpeg|*.webp) is_still=1;; *) is_still=0;; esac
  if [ "$is_still" = 1 ]; then
    frames=$(python3 -c "print(int(round($dur*24)))")
    ffmpeg -nostdin -v error -y -loop 1 -framerate 24 -i "$f" -frames:v "$frames" -vf "scale=1188:2112,zoompan=z='1+0.02*on/$frames':d=1:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':s=1080x1920:fps=24,$g,format=yuv420p" -an -c:v libx264 -crf 16 "$seg"
  else
    ffmpeg -nostdin -v error -y -ss "$in" -i "$f" -t "$dur" -vf "$BASE,$g" -an -c:v libx264 -crf 16 "$seg"
  fi
  echo "file '$seg'" >> "$WORK/list.txt"
done < "$SHOTS"
ffmpeg -nostdin -v error -y -f concat -safe 0 -i "$WORK/list.txt" -c copy "$WORK/joined.mp4"
# Global look: keep night blue, protect highlights, light grain.
VF="eq=contrast=1.06:saturation=0.94,noise=alls=6:allf=t"
while read -r s e y size font text; do
  [ -z "${s:-}" ] && continue; case "$s" in \#*) continue;; esac
  case "$font" in serif) ff=$FONT_SERIF; col="0xF3ECE2";; mark) ff=$FONT_MARK; col="0xE8A64A";; *) ff=$FONT_SANS; col="0xF3ECE2";; esac
  t=$(printf '%s' "$text" | sed "s/:/\\\\:/g; s/'/\\\\'/g")
  # 0.3 s fades unless the card starts at 0 (hard in)
  a="if(lt(t,$s),0,if(lt(t,$s+0.3),(t-$s)/0.3,if(lt(t,$e-0.3),1,if(lt(t,$e),($e-t)/0.3,0))))"
  [ "$s" = "0" ] && a="if(lt(t,$e-0.3),1,if(lt(t,$e),($e-t)/0.3,0))"
  VF="$VF,drawtext=fontfile='$ff':text='$t':fontsize=$size:fontcolor=$col:x=(w-text_w)/2:y=$y:shadowcolor=black@0.25:shadowx=0:shadowy=2:alpha='$a':enable='between(t,$s,$e)'"
done < "$SUPERS"
ffmpeg -nostdin -v error -y -i "$WORK/joined.mp4" -vf "$VF" -c:v libx264 -crf 17 -preset medium -pix_fmt yuv420p -movflags +faststart "$OUT"
ffprobe -v error -show_entries format=duration:stream=width,height,r_frame_rate -of csv=p=0 "$OUT"
