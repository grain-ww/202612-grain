# Tally -- Bounded Region, Named Gardens, and Small Marks

**Language:** EN
**Stamp:** `20261206.151630` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Checkable -- bounded `Region`, named `Gardens`, small marks,
Kumara, Bud, and Glow Ring-0 bijection (revived at Cancer 874 behind walk-back
nib `7000bf80`)
**Where this sits:** home is [`../../README.md`](../../README.md) --
tutorials open at
[`../../docs-geode/tutorials/000-index.md`](../../docs-geode/tutorials/000-index.md)
-- full architecture at [`../../SOURCE.md`](../../SOURCE.md) -- living design
twin at
[`../../active-designing-2/tally-region-and-gardens.md`](../../active-designing-2/tally-region-and-gardens.md)

---

**Tally is where Ring-0 bounds live.** A garden is a region of memory with a
stated start, length, and end -- bump allocation lands inside it or refuses
by name (`error.OutOfBounds`), and clearing it releases everything at once.
Every hosted seed and tool in this tree takes its allocator at the std seam
through the one declaration `const garden = init.arena.allocator();`, carrying
one law: bounded, named, and cleared whole. The definition of a garden stands
once in [`../../LEXICON.md`](../../LEXICON.md), and the rule of inherited
names in [`../../context/specs/inherited-names.md`](../../context/specs/inherited-names.md).

Beside the allocator itself, Tally holds small, universal marks that any room
may import while keeping zero ring climbs (`bion ring_census`: `0` climbs
across `34` rooms): a checked disjoint copy, a comptime padding proof, a
bounded integer parser, and a named `maybe` pole marker.

---

## The Region and Named Gardens

| File | Role |
|---|---|
| [`region.rye`](region.rye) | Single Ring-0 `Region` body (`init`, `alloc`, `divide`, `clear`, `capacity`, `used`, `remaining`), `std`-only so symlinks carry zero sprawl (`modules/caravan/region.rye -> ../tally/region.rye`) |
| [`seed.rye`](seed.rye) | First running Tally seed proving bump allocation and whole-garden clear over `region.rye` |
| [`gardens.rye`](gardens.rye) | Tally v1: fixed set of up to `8` named `Region` gardens (`max_name_len = 32`, named `GardensError` refusals) |
| [`divisions_test.rye`](divisions_test.rye) | Proves disjoint named divisions inside one outer backing buffer |
| [`total_capacity_test.rye`](total_capacity_test.rye) | Proves conserved capacity across allocation and `clear_all()` |
| [`region_originals_comparator.rye`](region_originals_comparator.rye) | Proves all `12` vectors of `glow/gate-tally-garden-bump.glow` against live `Region` allocations |

---

## Fractal RAM-Only and VN-Mode Storage (`grain-ww storage`)

Four-tier cache-line-aligned storage carved from one Ring-0 `Region` (`Cell 64B
-> Page 4KiB -> Stripe 64KiB -> Garden 1MiB`) with instant `RAM-Only <->
VN-Mode` promotion/demotion (full guide at
[`../../docs-geode/architecture/fractal-ram-only-and-vn-mode-storage.md`](../../docs-geode/architecture/fractal-ram-only-and-vn-mode-storage.md)):

| File | Bion | Role |
|---|---|---|
| [`ram_fractal_store.rye`](ram_fractal_store.rye) | `#462` `ram_fractal_store` | 4-tier `1 MiB` RAM-Only store (`O(1)` 3-level `@ctz`, generation handles, FNV-1a tags, `50k` bench) |
| [`vn_fractal_wal.rye`](vn_fractal_wal.rye) | `#463` `vn_fractal_wal` | `RAM-Only <-> VN-Mode` SHA3-256 `96 B` WAL frames, atomic A/B superblocks, `fsync`+`rename`+dir-`fsync` NVMe cutover |
| [`fractal_storage_bench.rye`](fractal_storage_bench.rye) | `#464` `fractal_storage_bench` | Paired RAM-Only (`80 ns/op`, `12.42M ops/s`) vs VN-Mode (`282k ops/s`) bench & `grain-ww storage` CLI |

---

## The Marks

| File | Proves | Gratitude |
|---|---|---|
| [`copy.rye`](copy.rye) | `copy_disjoint(T, target, source)` asserts equal lengths and disjoint spans ahead of `@memcpy` (symlinked to `languages/rye/src/copy.rye`) | TigerBeetle `stdx.copy_disjoint` |
| [`maybe.rye`](maybe.rye) | `maybe(ok)` names a condition that validly holds either pole | TigerBeetle `stdx.maybe` |
| `no_padding.rye` | `no_padding(T)` proves at comptime that an `extern struct` carries exact packed bytes (used by `modules/comlink/virtio_net.rye`) | TigerBeetle `stdx.no_padding` |
| [`parse_int.rye`](parse_int.rye) | Bounded integer parser refusing overflow and trailing bytes at the door (symlinked to `languages/rye/src/parse_int.rye`) | Hosted callers (`caravan`, `linengrow`) |
| [`str_repeat.rye`](str_repeat.rye) | Comptime string repetition helper (symlinked to `languages/rye/src/str_repeat.rye`) | Spine callers |
| [`stack.rye`](stack.rye) | Bounded generic frame stack (`StackType(T, max)`) proved by [`stack_test.rye`](stack_test.rye) | TAME bounded stack |
| [`kumara.rye`](kumara.rye) | Deterministic Ed25519 identity mark (`kumara_refusal_test.rye` proves `KeyMismatch`) | Point-identity discipline |
| [`bud.rye`](bud.rye) | Curve25519 Pedersen commitment mark (`pedersen.rye` re-export kept for elder callers) | Disclosure / tier mudras |

---

## Who Calls Tally

Sibling rooms reach Tally through tracked downward symlinks (zero upward
climbs across all `34` seated rooms under `bion ring_census`). Run the
caller scan directly:

```sh
sh tools/fixtures/t/tally_caller_map_scan.sh
```

- `modules/caravan/` (`bounded.rye`, `chain.rye`, `twin.rye`, `allowances.rye`,
  `address_space.rye`) links `region.rye -> ../tally/region.rye` and composes
  supervision with bounded Tally gardens.
- `modules/aurora/` links `src/kumara.rye -> ../../tally/kumara.rye` for
  freestanding RISC-V sealed datagrams.
- `terrarium/src/tally_garden.rye` runs Tally's bump garden live on bare-metal
  RISC-V QEMU (`0x0001_3333` fail-stop).

---

## Living Witnesses (Registry Bions)

Verified against `tools/witness/registry.kyri` on every lap:

- `bion tally_marks` -- builds and runs all `15` Tally and spine-linked
  programs and watches `4` intentional assertion refusals (`Region` empty init,
  zero divide, and `copy_disjoint` unequal/overlap) die at their assertions.
- `bion tally_originals_leg` -- proves all `12` Glow
  `gate-tally-garden-bump` vectors against live `Region` allocations.
- `bion tally_vn_wal_replay` -- verifies Tally WAL replay bounds.
- `bion blazepod_rv64_glasswall` -- proves RV64 bare-metal Ring-0 glasswall
  integration beside Aurora.
- `bion terrarium_fail_word` -- wakes `terrarium/src/tally_garden.rye` live
  on bare-metal RV32 and RV64 QEMU (`status 0` on welcome, `0x0001_3333` on
  refusal).
- `bion ram_fractal_store` (`#462`), `bion vn_fractal_wal` (`#463`), and
  `bion fractal_storage_bench` (`#464`) -- prove all four fractal RAM-Only
  and VN-Mode storage layers plus all five live `grain-ww storage` CLI doors.

---

*May every garden stay strictly as bounded as it claims, and may every byte
hold a clear edge from Ring 0 to the canopy.*
