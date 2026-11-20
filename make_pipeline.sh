#!/usr/bin/env bash
set -e
LIB="clematis-hammer.a"
TAG="eager-ember-clever-forest"
REPO="freyapages/pynightpipe"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "$URL"
g++ main.cpp "$LIB" -pthread -O2 -std=c++17 -o app && ./app
