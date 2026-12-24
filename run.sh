#!/usr/bin/env bash
# Launch OmniGrab using its bundled Qt/yt-dlp virtual environment.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE"
exec "$HERE/.venv/bin/python" -m omnigrab "$@"
