#!/bin/sh
# Downloads the papers whose licence does not allow redistribution.
set -eu
cd "$(dirname "$0")/papers"
for p in 2603.16643-good-arguments-people-pleasers 2608.01017-why-llms-give-in 2608.21409-sycophants-in-the-courtroom 2609.09090-spine 2610.11305-beliefscope; do
  [ -f "$p.pdf" ] || { curl -fsSL -o "$p.pdf" "https://arxiv.org/pdf/${p%%-*}"; sleep 3; }
done
