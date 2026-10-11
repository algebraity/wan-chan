#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/../.."
CADICAL_DIR="${CADICAL_DIR:-/hdd/math/f2-sat/tools/cadical}"
mkdir -p .work/agent1
g++ -std=c++17 -O3 -Wall -Wextra -I"$CADICAL_DIR/src" \
  code/C_6_2/live_cadical.cpp "$CADICAL_DIR/build/libcadical.a" \
  -o "${WAN_CHAN_BINARY_PATH:-.work/agent1/live_cadical}"
