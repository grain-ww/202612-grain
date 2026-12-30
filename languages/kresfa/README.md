# `languages/kresfa/` -- Kresfa (`.kres`), Grain's Seventh System Language

**Language:** EN
**Stamp:** `20261215.175911` (EST -- Section `2` / Quest `31` / Orbit `150` Dawn)
**Voice:** Teacher Reya / Kyri (Clear-Written + Radiant)
**Style:** Teacher at the Door (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Home:** [Tree Root](../../README.md) ->
[Languages Spine](../README.md) ->
[Clear-Written Canon](../../context/CLEAR_WRITING.md) ->
[Sui Move Gratitude](../../gratitude/sui-move.md) ->
[Quest 31 Kresfa Board](../../active-pulp-ww/projects/quest31-kresfa-seventh-system-language-sui-move-glow-mycelium.md)

---

## 1. What Kresfa (`.kres`) Is

Revived directly from elder **Chapter D (`Kresfa & Mycelium -- the tree's own
consensus`)**, **Kresfa (`.kres`)** is **Grain's seventh system language** --
our sovereign smart-contract language for **Mycelium** constellations
(`pledge`, `portage`, `dimeroll`, `linengrow`, & `375` civic commons):

- **Sui Move Linear Resource Objects:** Every ledger asset carries an explicit
  4-bit ability mask (`copy`, `drop`, `store`, `key`), explicit ownership
  (`owned`, `shared`, `immutable`, `wrapped`), capability tickets, one-time
  witnesses (`OTW`), atomic Programmable Transaction Blocks (PTBs), and
  deterministic gas + storage-rebate metering
  ([`gratitude/sui-move.md`](../../gratitude/sui-move.md)).
- **Glow Rune Clarity + Clear-Written TAME Guidance:** Contracts use Glow's
  structural runes (`+$` resource object, `|%` contract module, `++` entry arm,
  `~|` plain-English refusal sentence, `?>` precondition guard) paired with
  [`context/CLEAR_WRITING.md`](../../context/CLEAR_WRITING.md) vowel-bearing
  names and Teacher-at-the-Door `::` headers readable by eighth-graders in Bloom
  and veteran protocol engineers alike.
- **Zero-`-lc` Native Lowering:** Every Kresfa contract lowers cleanly through
  Clear-Written Glow into byte-exact Mirror-Rye (`rye/`) with deterministic
  receipts and zero external VM dependencies.

---

## 2. Live Kresfa (`.kres`) Foundation Bions (`Orbit 150`, `#1,065..#1,074`)

| Bion | Source (`languages/kresfa/`) | Linear Contract Invariant Proven |
|---|---|---|
| **`#1,065`** | [`kresfa_ability_set.glow`](kresfa_ability_set.glow) -> [`rye/kresfa_ability_set.rye`](rye/kresfa_ability_set.rye) | 4-ability bitmask (`copy=1`, `drop=2`, `store=4`, `key=8`), linear asset & UID enforcement (`316/316` Mirror-Rye!) |
| **`#1,066`** | [`kresfa_object_owner.glow`](kresfa_object_owner.glow) -> [`rye/kresfa_object_owner.rye`](rye/kresfa_object_owner.rye) | Owned/Shared/Immutable/Wrapped object ownership state machine & monotonic versioning (`317/317` Mirror-Rye!) |
| **`#1,067`** | [`kresfa_capability_cap.glow`](kresfa_capability_cap.glow) -> [`rye/kresfa_capability_cap.rye`](rye/kresfa_capability_cap.rye) | Explicit `StewardCap`/`MintCap` capability tickets & One-Time Witness (`OTW`) single-init guard (`318/318` Mirror-Rye!) |
| **`#1,068`** | [`kresfa_linear_move.glow`](kresfa_linear_move.glow) -> [`rye/kresfa_linear_move.rye`](rye/kresfa_linear_move.rye) | Linear move conservation (`send + keep == value`), zero double-spend, & explicit zero-value burn (`319/319` Mirror-Rye!) |
| **`#1,069`** | [`kresfa_ptb_batch.glow`](kresfa_ptb_batch.glow) -> [`rye/kresfa_ptb_batch.rye`](rye/kresfa_ptb_batch.rye) | Atomic Programmable Transaction Block (`PTB`) `1..64` command batcher & gas guard (**HISTORIC `320/320` Mirror-Rye!**) |
| **`#1,070`** | [`kresfa_gas_rebate.glow`](kresfa_gas_rebate.glow) -> [`rye/kresfa_gas_rebate.rye`](rye/kresfa_gas_rebate.rye) | Deterministic compute gas + storage-fund deletion rebate meter (**HISTORIC `1,070` Bions & `910` `.glow`!**) |
| **`#1,071`** | [`kresfa_pledge_portage.glow`](kresfa_pledge_portage.glow) -> [`rye/kresfa_pledge_portage.rye`](rye/kresfa_pledge_portage.rye) | Revived elder Chapter D Mycelium two-phase `Pledge -> Portage` & `Lapse` deadline settlement (`322/322` Mirror-Rye!) |
| **`#1,072`** | [`kresfa_dimeroll_vault.glow`](kresfa_dimeroll_vault.glow) -> [`rye/kresfa_dimeroll_vault.rye`](rye/kresfa_dimeroll_vault.rye) | Zero-sum Dimeroll & Linengrow shared civic vault (`>= 20%` commons reserve, exact pool conservation, `323/323` Mirror-Rye!) |
| **`#1,073`** | [`kresfa_foundation_seal.glow`](kresfa_foundation_seal.glow) -> [`rye/kresfa_foundation_seal.rye`](rye/kresfa_foundation_seal.rye) | 9-pillar Kresfa (`.kres`) Seventh System Language foundation seal (`7` languages, `37` rooms, **`324/324` Mirror-Rye!**) |
| **`#1,074`** | [`kresfa_foundation_gate.rye`](kresfa_foundation_gate.rye) + [`examples/pledge.kres`](examples/pledge.kres) | Live 9-pillar native Rye gate + Grain's first live `.kres` smart contract (**HISTORIC `1,250` Confirmations & `2,295/2,295` live!**) |
| **`#1,075`** | [`kresfa_lexer_tokens.glow`](kresfa_lexer_tokens.glow) -> [`rye/kresfa_lexer_tokens.rye`](rye/kresfa_lexer_tokens.rye) | Orbit `151` Dawn: deterministic `.kres` lexical token scanner (`kresfa-v1`, ASCII, `<= 80` cols, Glow runes, **`325/325` Mirror-Rye!**) |
| **`#1,076`** | [`kresfa_ast_parser.glow`](kresfa_ast_parser.glow) -> [`rye/kresfa_ast_parser.rye`](rye/kresfa_ast_parser.rye) + [`examples/portage.kres`](examples/portage.kres) | Kresfa `.kres` AST parser + live Mycelium Portage contract `#2/6` (`326/326` Mirror-Rye!) |
| **`#1,077`** | [`kresfa_linearity_checker.glow`](kresfa_linearity_checker.glow) -> [`rye/kresfa_linearity_checker.rye`](rye/kresfa_linearity_checker.rye) + [`examples/dimeroll_escrow.kres`](examples/dimeroll_escrow.kres) | Static zero-double-spend & zero-leak linearity verifier + Dimeroll escrow contract `#3/6` (`327/327` Mirror-Rye!) |
| **`#1,078`** | [`kresfa_glow_lowerer.glow`](kresfa_glow_lowerer.glow) -> [`rye/kresfa_glow_lowerer.rye`](rye/kresfa_glow_lowerer.rye) + [`examples/linengrow_commons.kres`](examples/linengrow_commons.kres) | Clear-Written `.kres -> .glow` lowering pass + Linengrow commons contract `#4/6` (`328/328` Mirror-Rye!) |
| **`#1,079`** | [`kresfa_rye_emitter.glow`](kresfa_rye_emitter.glow) -> [`rye/kresfa_rye_emitter.rye`](rye/kresfa_rye_emitter.rye) + [`examples/star_registry.kres`](examples/star_registry.kres) | Deterministic `.kres -> .glow -> .rye` emitter + Star Registry contract `#5/6` (**HISTORIC `2,300/2,300` live!**) |
| **`#1,080`** | [`kresfa_cap_verifier.glow`](kresfa_cap_verifier.glow) -> [`rye/kresfa_cap_verifier.rye`](rye/kresfa_cap_verifier.rye) + [`examples/dive_treasury.kres`](examples/dive_treasury.kres) | Static `StewardCap`/OTW verifier + Dive Treasury `#6/6` (**DOUBLE HISTORIC `1,080` Bions & `330/330` Mirror-Rye!**) |
| **`#1,081`** | [`kresfa_ptb_executor.glow`](kresfa_ptb_executor.glow) -> [`rye/kresfa_ptb_executor.rye`](rye/kresfa_ptb_executor.rye) | Atomic multi-contract PTB executor spanning all `6/6` live Mycelium `.kres` modules (`331/331` Mirror-Rye!) |
| **`#1,082`** | [`kresfa_first_hour_guard.glow`](kresfa_first_hour_guard.glow) -> [`rye/kresfa_first_hour_guard.rye`](rye/kresfa_first_hour_guard.rye) | Stranger First-Hour (`6` cold steps, `<= 300 s`) & Palisade honesty contract (`332/332` Mirror-Rye!) |
| **`#1,083`** | [`kresfa_compiler_seal.glow`](kresfa_compiler_seal.glow) -> [`rye/kresfa_compiler_seal.rye`](rye/kresfa_compiler_seal.rye) | `9/9` Orbit `151` Kresfa compiler, `6/6` `.kres` contracts, & First-Hour seal (**`333/333` Mirror-Rye!**) |
| **`#1,084`** | [`kresfa_compiler_gate.rye`](kresfa_compiler_gate.rye) (`--check` & `--first-hour`) | Zero-`-lc` live compiler checker across all `6/6` `.kres` + Muse honesty (**HISTORIC `1,260` Conf & `2,305/2,305` live!**) |

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Languages Spine](../README.md) ->
[Sui Move Gratitude](../../gratitude/sui-move.md) ->
[Quest 31 Kresfa Board](../../active-pulp-ww/projects/quest31-kresfa-seventh-system-language-sui-move-glow-mycelium.md)
