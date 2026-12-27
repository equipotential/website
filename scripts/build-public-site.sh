#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
dist_dir="$repo_root/dist"
output_dir=${1:-"$repo_root/.site-preview"}

if [ "$output_dir" = "$repo_root" ] || [ "$output_dir" = "$dist_dir" ]; then
  echo "Choose a separate output directory for the selected public pages." >&2
  exit 1
fi

rm -rf -- "$output_dir"
mkdir -p "$output_dir/assets/brand"
cp "$dist_dir/index.html" "$dist_dir/global-challenge.html" "$dist_dir/human-space-exploration.html" "$dist_dir/contact.html" "$dist_dir/home-vision.css" "$dist_dir/global-challenge.css" "$dist_dir/topic-pages.css" "$dist_dir/contact.css" "$dist_dir/contact.js" "$dist_dir/space-topics.js" "$output_dir/"
cp "$dist_dir/assets/brand/equipotentiallab-mark-deck.jpg" "$dist_dir/assets/brand/logo.png" "$output_dir/assets/brand/"
cp "$dist_dir/favicon.ico" "$output_dir/favicon.ico"
cp "$dist_dir/assets/earth-hero.png" "$output_dir/assets/"
cp "$dist_dir/assets/earth-cover.jpg" "$output_dir/assets/"
cp "$dist_dir/assets/physics-nuclear-fusion.jpg" "$dist_dir/assets/physics-quantum-computing.jpg" "$dist_dir/assets/physics-semiconductors.jpg" "$dist_dir/assets/physics-ai-computing.jpg" "$dist_dir/assets/physics-aviation.jpg" "$dist_dir/assets/physics-space-exploration.jpg" "$output_dir/assets/"
cp "$dist_dir/assets/lunar-colony-planning-v2.png" "$output_dir/assets/"
cp "$dist_dir/assets/lunar-ai-data-center-2026-12-21.png" "$output_dir/assets/"
cp "$dist_dir/assets/tasc-workspace-2026-12-20.png" "$dist_dir/assets/tasc-memory-graph-2026-12-21.png" "$dist_dir/assets/tasc-advanced-numerical-methods-2026-12-22.png" "$output_dir/assets/"

echo "Prepared the current public pages in $output_dir"
