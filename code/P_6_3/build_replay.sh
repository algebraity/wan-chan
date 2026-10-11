#!/usr/bin/env bash
set -eu
task_root=$(cd "$(dirname "$0")/../.." && pwd)
cadical_path=${CADICAL_DIR:-/hdd/math/f2-sat/tools/cadical}
replay_directory="$task_root/.work/agent1/P_6_3/verification-bin"
mkdir -p "$replay_directory"
c++ -O2 -std=c++17 "$task_root/code/C_6_2/rup_check.cpp" -o "$replay_directory/rup_check"
c++ -O2 -std=c++17 -I"$cadical_path/src" "$task_root/code/T_6_2/replay_cadical.cpp" "$cadical_path/build/libcadical.a" -o "$replay_directory/replay_cadical"
