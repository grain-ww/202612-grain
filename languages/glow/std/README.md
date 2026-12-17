# Glow Standard Library (`languages/glow/std/`)

**Language:** EN
**Stamp:** `20261205.171330` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant)
**Status:** Living (`Room: checkable` -- shared citizen Glow shapes, preludes,
and desk rooms seated beneath the Spine of [`../../README.md`](../../README.md))
**Where this sits:** Spine room [`../README.md`](../README.md) -- Language room
[`../../README.md`](../../README.md) -- Repository home
[`../../../README.md`](../../../README.md)

---

## What This Room Holds

`languages/glow/std/` holds the shared userland library written **in Glow**
(`.glow`): reusable prelude definitions, civic shape predicates, and the desk
hierarchy that separates data shapes, shared gates, and runnable generators.
The Glow compiler and rune lowerers written in Rye live one level up in
[`../README.md`](../README.md), while domain folds live inside
[`../../../modules/README.md`](../../../modules/README.md).

## Inventory (`git ls-files`, 15 Tracked Files)

| Path | Count | Role |
| --- | ---: | --- |
| `*.glow` (top level) | 6 | Shared prelude (`comlink-prelude.glow`) and five civic shape/tile predicates (`shape-consent-grant.glow`, `shape-consent-revoke.glow`, `shape-grant-family-count.glow`, `shape-pool-agent-slot.glow`, `tile-root-count.glow`) |
| [`desks/`](desks/README.md) | 8 | Userland desk tree: [`shape/`](desks/shape/README.md) (data-shape museum + [`PLACARD.md`](desks/shape/PLACARD.md)), [`gate/`](desks/gate/README.md) (shared arms), [`gen/`](desks/gen/README.md) (generators), plus pointer doors [`app/`](desks/app/README.md), [`sec/`](desks/sec/README.md), and [`til/`](desks/til/README.md) |
| [`README.md`](README.md) | 1 | This room home page |

## Standing Witnesses

- `bion glow_mill` -- exercises the Glow Mill rune matrix (`48` runes) and
  six-pass compilation table from [`../README.md`](../README.md).
- `bion ring0_bijection` -- proves the four Ring-0 Glow gate desks agree
  across `43` vectors with their Rye twins.

---

*Every shared shape sits in plain sight where any citizen desk can read it.*
