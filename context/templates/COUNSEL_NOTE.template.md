# Dated Counsel Note -- Example Hint (`counsel/date/YYYYMMDD/`)

**Language:** EN
**Stamp:** `YYYYMMDD.HHMMSS` (TZ)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Filename Pattern:** `counsel/date/YYYYMMDD/YYYYMMDD-HHMMSS-tz_topic.md`
**Audience:** Incoming model bench (Gemini, Claude, Codex, Cursor) or human peer
**Myofascia Home:** [Tree Root](../../README.md) -> [Templates](README.md)

---

## Purpose of a Counsel Page

A counsel note captures one hard-won lesson, pitfall, or architectural hint
discovered on real metal so the next agent or collaborator saves hours on day
one. Counsel notes stay strictly private inside `counsel/` while general
lessons graduate into [`../../docs-geode/`](../../docs-geode/README.md).

---

## Worked Example: Keeping Cross-Room Rye Imports Clean

- **Context:** Building a new Ring-1 module under `modules/acme/` that needs
  atomic file writes and Ed25519 `.kyri` receipt signing.
- **Preferred Path:** Import shared Ring-0 helpers directly via relative paths
  (`@import("../tally/metal_io.rye")` and `@import("../tally/receipt_sign.rye")`).
  `languages/rye/bin/rye` resolves transitive cross-room DAG modules natively
  with zero symlinks under both default and `RYE_PID_SHADOWS=1` modes.
- **Verification Command:**
  ```sh
  RYE_PID_SHADOWS=1 sh tools/fixtures/r/rye_build.sh \
    modules/acme/my_engine.rye -femit-bin=tools/.build/my_engine
  ```
- **When to Graduate:** Once three peers reuse the same pattern, distill it
  into a concise guide inside [`../../docs-geode/operations/`](../../docs-geode/operations/README.md).
