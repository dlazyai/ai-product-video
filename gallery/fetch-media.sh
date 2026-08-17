#!/usr/bin/env bash
# Download the motion-preview MP4s into gallery/media/ for local preview.
# They are not tracked in git.
#
# The 209 preview clips were produced by the upstream project and are hosted on
# ITS `gallery-media` release, so we pull from there rather than duplicating
# ~1GB of video. To serve them yourself, mirror that release onto this repo and
# switch --repo below to dlazyAI/ai-product-video.
set -euo pipefail
cd "$(dirname "$0")"
gh release download gallery-media \
  --repo Vincentwei1021/video-shotcraft \
  --dir media \
  --pattern '*.mp4' \
  --clobber
echo "done: $(ls media/*.mp4 | wc -l | tr -d ' ') clips in gallery/media/"
