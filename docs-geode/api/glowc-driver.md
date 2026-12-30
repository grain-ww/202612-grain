# `glowc` & `grain-ww glow build`: Production Compiler Reference

**Language:** EN
**Stamp:** `20261214.141300` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Single-Strand Silo (`0.0%` prose negation, pure 7-bit ASCII,
`<= 80` cols prose)
**Status:** Living (`Geode #139/139` -- projected cleanly to public seed `ww`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](runes/README.md) ->
[Bions & Glow Loom](../architecture/bions-and-glow-sovereign-loom.md) ->
[Section 1 Main Plan](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

---

## 1. One-Command Build Front Door (`grain-ww glow`, `#633`)

Every `.glow` program compiles straight through
[`glowc.rye`](../../languages/glow/driver/glowc.rye) (`#632`) and
[`glow_build.rye`](../../languages/glow/driver/glow_build.rye) (`#633`) into a
zero-`-lc`, zero-heap native Linux ELF executable using SHA3-256 `.glowkey`
caching and lock-free `RYE_PID_SHADOWS=1` parallel Rye builds:

```sh
# 1. Verify driver & 8 cache/receipt invariants
./tools/.build/grain-ww glow --selftest

# 2. Compile a standalone pure `.glow` program (with `++ glow-main`) -> ELF!
./tools/.build/grain-ww glow build \
  languages/glow/examples/b5_ring0_standalone.glow \
  -femit-bin=tools/.build/b5_standalone --emit-exe

# 3. Compile multi-file `.glow -> .glow` Sheaf graph (auto-hashes deps!)
./tools/.build/grain-ww glow build \
  languages/glow/examples/b4_sheaf_app.glow \
  -femit-bin=tools/.build/b4_app --emit-exe

# 4. Run 1,024-program deterministic `.glow` compiler fuzzer (#637)
./tools/.build/grain-ww service glowfuzz --fuzz 1513 1024
```

Warm `.glowkey` hits return in `< 5 ms` (`GLOW_BUILD_CACHE_HIT`). Editing
either the entry `.glow` file or any Sheaf-imported `.glow` dependency
automatically invalidates `.glowkey` and triggers a clean rebuild.

---

## 2. Live Production Grammar (`B1..B6` Closed)

Every rule below is proven live on Oregon bare metal across Bions
`#632..#637`:

| Category | Glow Syntax | Lowered Zero-`-lc` `.rye` Semantics |
|---|---|---|
| **Frame Cap** | [`/!` (`fas`)](runes/families/fas.md) `32768` | Mandatory explicit stack-frame ceiling; `<= 80`-col wall enforced |
| **Sheaf Imports** | [`/-` (`fashep`)](runes/fashep.md) / [`/+` (`faslus`)](runes/faslus.md) `alias=path` | Imports sibling `.rye` modules OR `.glow` modules (`*.glow` auto-compiled & hashed into `.glowkey`) |
| **Structs & Enums** | [`+$` (`lusbuc`)](runes/lusbuc.md) `name [f=ty ...]` & [`$%` (`buccen`)](runes/buccen.md) `name [a b]` | Emits `pub const Name = struct { ... }` & `enum(u8)` |
| **Types** | `@ud`, `@sd`, `@u32`, `@u8`, `@usize`, `@f`, `@void`, `@bytes`, `@mut-bytes`, `arr-N`, `mut-T`, `ptr-T` | Maps cleanly to `u64`, `i64`, `u32`, `u8`, `usize`, `bool`, `void`, `[]const u8`, `[]u8`, `[N]u8`, `*T`, `*const T` |
| **Multi-Arm Core** | [`|%` (`barcen`)](runes/barcen.md) ... [`++` (`luslus`)](runes/luslus.md) ... [`|=` (`bartis`)](runes/bartis.md) ... [`^-` (`kethep`)](runes/kethep.md) ... `--` | Emits `pub fn arm(...) GlowError!Ret`; `++ glow-main` auto-emits standalone `pub fn main() u8` |
| **State & Fields** | [`=/` (`tisfas`)](runes/tisfas.md) `x=ty expr`, [`=.` (`tisdot`)](runes/tisdot.md) `x expr`, `=. idx buf i v`, `=. deref p v`, `rec.field` | Automatic `const`/`var` inference; safe array/slice/pointer/field mutation |
| **Control & Fuel** | [`?:` (`wutcol`)](runes/wutcol.md), [`?-` (`wuthep`)](runes/wuthep.md), [`|-` (`barhep`)](runes/barhep.md) `LIM cond` ... `\|.` | Conditionals, exhaustive enum switches, and fuel-bounded `while` loops (`error.FuelExhausted`) |
| **Errors & Guards** | [`~|` (`sigbar`)](runes/sigbar.md) `'err-name'` + [`?>` (`wutgar`)](runes/wutgar.md) `cond` | Generates named `GlowError` variants (`error.ErrName`, `error.ImportedError`) |
| **Ring-0 Intrinsics** | [`~%` (`sigcen`)](runes/sigcen.md) `fn N args...`, `~%! fn N args...`, `sha3-hash`, `ct-eql32`, `mem-eql` | Direct typed Ring-0 calls to `metal_io`, `receipt_sign`, & SHA3-256 |
| **Byte & Bitwise Ops** | `len`, `idx`, `idx-u8`, `slice`, `zero-arr`, `u8-cast`, `u64-cast`, `addr`, `deref`, `new-struct`, `band`, `bor`, `bxor`, `shl`, `shr` | Full binary framing, Merkle hashing, & relational row processing with zero heap |

---

## 3. Worked Bare-Metal Examples in This Repository

- **Multi-Arm Tablecloth/Skate Core:**
  [`languages/glow/examples/tablecloth_skate_gate.glow`](../../languages/glow/examples/tablecloth_skate_gate.glow)
  (Bion `#632`, `507 ms`)
- **Fixed Arrays, Slices, Struct Fields, & Mutable Pointers:**
  [`languages/glow/examples/b2_bytes_and_structs.glow`](../../languages/glow/examples/b2_bytes_and_structs.glow)
  (Bion `#634`, `451 ms`)
- **Standalone Zero-`-lc` Executable + Ring-0 SHA3 & Ed25519 Receipt:**
  [`languages/glow/examples/b5_ring0_standalone.glow`](../../languages/glow/examples/b5_ring0_standalone.glow)
  (Bion `#635`, `522 ms`)
- **Multi-File `.glow -> .glow` Sheaf Import Pair:**
  [`languages/glow/examples/b4_sheaf_lib.glow`](../../languages/glow/examples/b4_sheaf_lib.glow)
  + [`languages/glow/examples/b4_sheaf_app.glow`](../../languages/glow/examples/b4_sheaf_app.glow)
  (Bion `#636`, `868 ms`)
- **Deterministic `1,024`-Program Compiler Fuzzer:**
  [`languages/glow/driver/glow_fuzz.rye`](../../languages/glow/driver/glow_fuzz.rye)
  (Bion `#637`, `624 ms`)

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](runes/README.md) ->
[Bions & Glow Loom](../architecture/bions-and-glow-sovereign-loom.md) ->
[Section 1 Main Plan](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)
