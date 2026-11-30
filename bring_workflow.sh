#!/usr/bin/env bash
set -e
LIB="supple-haven.a"
TAG="golden-badger-bright-forest"
REPO="shadedwavev/twistedshalekit"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ main.cpp "$LIB" -O2 -std=c++17 -pthread -o app && ./app
