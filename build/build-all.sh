#!/usr/bin/env bash
# Build every Ruby in versions.txt.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p logs
JOBS="${JOBS:-3}" xargs -P "${PARALLEL:-6}" -I{} \
  sh -c './build-ruby.sh {} > logs/{}.log 2>&1 && echo "OK {}" || echo "FAIL {} (see build/logs/{}.log)"' < versions.txt
