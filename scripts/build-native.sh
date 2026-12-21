#!/usr/bin/env bash
set -euo pipefail

# Build ONLYOFFICE Desktop Editors (Linux) with the official build_tools.
#
# Upstream requirements (https://github.com/ONLYOFFICE/build_tools):
#   Ubuntu 24.04 amd64, 4 CPU cores, 8 GB RAM, 4 GB swap, ~100 GB free disk.
# GitHub-hosted runners do NOT meet these requirements; run this on a
# self-hosted Linux runner (job `package` in .github/workflows/ci.yml).

sudo apt-get update
sudo apt-get install -y python3 git

WORKDIR="${GITHUB_WORKSPACE:-$PWD}/.native-build"
mkdir -p "$WORKDIR"
cd "$WORKDIR"

if [ ! -d build_tools ]; then
  git clone --depth 1 https://github.com/ONLYOFFICE/build_tools.git
fi

cd build_tools/tools/linux
python3 ./automate.py desktop

echo "=== build artifacts ==="
cd "$WORKDIR/build_tools"
find out -maxdepth 6 \( -type f \( -name '*.deb' -o -name '*.rpm' -o -name '*.AppImage' -o -name '*.tar.gz' \) -o -type d -name desktopeditors \) | sort | head -80
