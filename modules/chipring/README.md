# Chipring -- Ring 1 Hardware-Bounded Ring Buffers

**Language:** EN
**Stamp:** `20261205.105837` (EST)
**Voice:** Reya (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- Ring 1 bounded ring-buffer primitives
seated in `chipring_core.rye` beside its pure Glow gate desk)
**Front Doors:** [`../README.md`](../README.md) | [`../../README.md`](../../README.md)

---

`modules/chipring/` holds bounded ring-buffer primitives and their pure Glow
invariants for Ring 1 hardware and enclosure queues (`chipring_core.rye`).

## Living Witnesses (Registry Spindles)

Verified against `tools/witness/registry.kyri` on every lap:

- `spindle chipring_core` -- builds and runs `modules/chipring/chipring_core.rye`
  selftest on metal.

---

*May every ring buffer hold its bound in plain sight and wrap cleanly at the
edge.*
