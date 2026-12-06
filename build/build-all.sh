#!/usr/bin/env bash
# Build every Ruby in versions.txt plus ruby-head (current ruby/ruby master).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p logs
HEAD_SHA="${HEAD_SHA:-$(git ls-remote https://github.com/ruby/ruby.git refs/heads/master | cut -f1)}"
echo "ruby-head = $HEAD_SHA"
{ echo head; cat versions.txt; } | JOBS="${JOBS:-3}" xargs -P "${PARALLEL:-6}" -I{} \
  sh -c './build-ruby.sh {} '"$HEAD_SHA"' > logs/{}.log 2>&1 && echo "OK {}" || echo "FAIL {} (see build/logs/{}.log)"'
