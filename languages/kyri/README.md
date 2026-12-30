# Kyri (`languages/kyri/`) -- Immutable Boundary Records

**Language:** EN
**Stamp:** `20261205.171330` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant)
**Status:** Living (`Room: checkable` -- Spine language for immutable,
line-oriented boundary records, receipts, censuses, and profiles)
**Where this sits:** Spine room [`../README.md`](../README.md) -- Repository
home [`../../README.md`](../../README.md) -- Scribe reader
[`scribe/README.md`](scribe/README.md)

---

## What This Room Holds

**Kyri** (`.kyri`) is the Spine notation for immutable boundary records across
the Grain ecosystem: witness registries, census tables, session logs, batons,
profiles, and signed receipts. Every Kyri document opens with `format <name>`,
followed by line-oriented `key value` fields with `#` comments, plain 7-bit
ASCII, and explicit line-continuation rules -- readable by eye in any terminal
and parsed zero-copy in bounded memory.

## Inventory (`git ls-files`, 8 Tracked Files)

| Path | Count | Role |
| --- | ---: | --- |
| [`receipt.rye`](receipt.rye) | 1 | Standalone Kyri receipt generator and validator |
| [`scribe/`](scribe/README.md) | 6 | Zero-copy Kyri reader (`reader.rye`), format dispatcher (`session-log-v1`, `baton-v1`), and bounded validation proofs |
| [`README.md`](README.md) | 1 | This room home page |

## Continuation Rule (Shared with Brix)

Every `.kyri` and `.brix` line stays within `80` columns. Long values fold
under one shared rule with two explicit forms, implemented by
[`scribe/reader.rye`](scribe/reader.rye):

1. **Plus continuation (`+ <tail>`):** Joins `<tail>` directly onto the row
   above with **zero space**, keeping indivisible tokens such as 128-hex
   Ed25519 signatures, SHA3 digests, and long paths whole.
2. **Repeated key (`<key> <more>`):** Continues prose across lines with **one
   space** when joined (`join_prose`), while preserving individual rows for
   list keys.

## Standing Witnesses

- `bion kyri_brix_continuation` -- proves `+ ` zero-space unfolding,
  repeated-key single-space prose joining, `81`-col and orphan-`+` refusals,
  and live folding on `modules/kumara/example-instance.kyri`.
- `bion kyri_brix_census` -- enforces Kyri and Brix formatting discipline
  across every living record in the repository.
- `bion registry_parity` -- verifies `tools/witness/registry.kyri` matches
  `tools/witness_all.rish` row for row (`280` bions).
- `bion gate_table` -- reads `modules/fusion/gates.kyri` and holds `16`
  walled rooms to `80` columns.

---

*One calm line notation carries every boundary record from desk to metal.*
