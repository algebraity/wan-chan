#!/usr/bin/env bash
set -eu
task_root=$(cd "$(dirname "$0")/../.." && pwd)
cadical_path=${CADICAL_DIR:-/hdd/math/f2-sat/tools/cadical}
mkdir -p "$task_root/.work/agent1"
c++ -O2 -std=c++17 "$task_root/code/C_6_2/rup_check.cpp" -o "$task_root/.work/agent1/rup_check"
c++ -O2 -std=c++17 -I"$cadical_path/src" "$task_root/code/C_6_2/replay_cadical.cpp" "$cadical_path/build/libcadical.a" -o "$task_root/.work/agent1/replay_cadical"
