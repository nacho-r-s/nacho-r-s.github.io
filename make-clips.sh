#!/usr/bin/env bash
# Turns a project video into the looping card clip + poster image the site expects.
#
# Usage:
#   ./make-clips.sh <slug> <input-video> [start-seconds] [length-seconds]
#
# Example:
#   ./make-clips.sh atlas-engine ~/Videos/atlas_demo.mp4 12 8
#
# Writes:
#   assets/clips/<slug>.mp4     silent, 640 px wide, H.264, about 0.5–1.5 MB
#   assets/posters/<slug>.webp  a still frame shown while the clip loads
#
# Slugs used by index.html:
#   atlas-engine  twin-stones  ray-casted-tunnel  project-manhattan  cave-generator
#   sound-project  game-jam-2021  space-heroes  puzzle-game  materials-landscape
#   joysticks-game  streets-of-rage  super-crate-box-clone  structur  agilex
#
# Needs ffmpeg (macOS: brew install ffmpeg · Windows: winget install ffmpeg).

set -euo pipefail
slug="${1:?slug missing}"; in="${2:?input video missing}"
start="${3:-0}"; len="${4:-8}"
cd "$(dirname "$0")"
mkdir -p assets/clips assets/posters

ffmpeg -y -loglevel error -ss "$start" -t "$len" -i "$in" \
  -vf "scale=640:-2:flags=lanczos,fps=30" -an \
  -c:v libx264 -preset veryfast -crf 28 -pix_fmt yuv420p -movflags +faststart \
  "assets/clips/$slug.mp4"

ffmpeg -y -loglevel error -ss "$start" -i "$in" -frames:v 1 \
  -vf "scale=640:-2:flags=lanczos" -c:v libwebp -quality 80 \
  "assets/posters/$slug.webp"

echo "Made assets/clips/$slug.mp4 ($(du -h "assets/clips/$slug.mp4" | cut -f1)) and assets/posters/$slug.webp"
