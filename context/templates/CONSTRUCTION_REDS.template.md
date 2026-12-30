# Construction Reds Ledger (`construction/REDS.md`)

**Language:** EN
**Stamp:** `YYYYMMDD.HHMMSS` (TZ)
**Voice:** Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Personal starter template (copy to `construction/REDS.md`;
withheld from `ww` by `template-manifest.kyri`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Templates](README.md) -> [Docs Geode](../../docs-geode/README.md)

---

## How a Personal Reds Ledger Works

Under **Fire (TAME & Reds-First)**, every concrete failure discovered on real
metal earns one numbered entry (`%001`, `%002`, ...) with three honest fields:

1. **Exact reproducer:** One command anyone on your pier can run right now.
2. **Root cause:** The measured physical reason the invariant broke.
3. **Permanent witness pin:** The test or ratchet that proves the repair stays
   green forever once sealed.

An open red pauses new feature sprawl until it seals or carries an explicit
steward deferral stamp.

---

## Example Entries (Replace with Your Own Measurements)

### `%001` -- Example Sealed Red: Aliased Reader Buffer in CLI Metadata Parse

- **Status:** `sealed` (`YYYYMMDD.HHMMSS`)
- **Surface:** `languages/rishi/grain_ww_cli.rye` (`read_brix_meta`)
- **Reproducer:** `./tools/.build/grain-ww doctor` printed stale fallback
  reading instead of live `.brix` value.
- **Root Cause:** Passed the same `2048`-byte stack array as both the buffered
  reader storage and the destination slice of `readSliceShort`.
- **Fix & Witness:** Separated `rbuf: [256]u8` from `raw: [2048]u8`, rebuilt
  `tools/.build/grain-ww`, and verified live `.brix` output via
  `./tools/.build/grain-ww version && ./tools/.build/grain-ww doctor`.

### `%002` -- Example Open Red: Slow Cold Build on Custom Module

- **Status:** `open` (`YYYYMMDD.HHMMSS`)
- **Surface:** `modules/acme/my_new_tool.rye`
- **Reproducer:** `RYE_PID_SHADOWS=1 sh tools/fixtures/r/rye_build.sh
  modules/acme/my_new_tool.rye -femit-bin=tools/.build/my_new_tool`
- **Next Step:** Profile compile time, trim unused imports, and add a fast
  witness under `tools/acme/my_new_tool_witness.rish`.
