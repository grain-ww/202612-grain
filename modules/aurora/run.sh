#!/bin/sh
# aurora/run.sh -- build an Aurora stage with Rye, and wake it in an emulator.
#
# Usage: modules/aurora/run.sh [stage]     (stage defaults to "seed")
#        RYE_SMP=2 modules/aurora/run.sh wire
#        RYE_WIDTH=64 modules/aurora/run.sh seed
#
# Orchestration lives in tools/aurora/aurora_run.rish; this entry point keeps the
# stable path named in modules/aurora/README.md and the design docs.
set -eu

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
cd "$repo"

exec languages/rishi/bin/rishi run tools/aurora/aurora_run.rish "$@"
