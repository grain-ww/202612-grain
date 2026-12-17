# Sui Move -- Sam Blackshear & Mysten Labs, Object-Centric Linear Smart Contracts

**Honors:** Sam Blackshear and the Sui Move contributors at Mysten Labs, who
showed that smart contracts become dramatically safer, faster to parallelize,
and easier to reason about when every digital asset is modeled as a first-class
**linear object** carrying explicit abilities (`key`, `store`, `copy`, `drop`)
and explicit ownership (`owned`, `shared`, `immutable`, `wrapped`).

**Role for us:** Sui Move's linear resource model, explicit capability tickets,
one-time witnesses, storage-fund rebates, and atomic Programmable Transaction
Blocks (PTBs) are the direct inspiration for **Kresfa (`.kres`)**, Grain's
seventh system language ([`../languages/kresfa/README.md`](../languages/kresfa/README.md))
powering revived elder Chapter D Mycelium consensus (`pledge`, `portage`,
`dimeroll`, `linengrow`, & `375` constellation commons).

**What we carry (studied clean-room)**

- **Four explicit linear abilities (`key`, `store`, `copy`, `drop`).** Making
  every type declare whether it may be copied, discarded, stored inside another
  object, or keyed globally prevents entire classes of double-spend and silent
  asset-loss bugs before code ever executes.
- **Object-centric ownership & parallel fast paths.** Separating single-owner
  objects from shared-consensus objects lets simple transfers bypass global
  contention while keeping shared civic vaults strictly ordered.
- **Capability-based authority (`StewardCap`, `MintCap`, `OTW`).** Replacing
  ambient caller-address checks with explicit linear capability objects makes
  authority inspectable, transferable, and verifiable at compile time.
- **Atomic Programmable Transaction Blocks (PTBs) & storage rebates.** Composing
  multiple contract arms into one atomic whole-batch transaction and rewarding state
  cleanup aligns economic incentives with lean long-term ledger health.

**What we leave**

- **Upstream Rust/Move VM binaries and external runtime crates.** Every line of
  **Kresfa (`.kres`)** is authored clean-room in Clear-Written Glow and zero-`-lc`
  Rye under TAME fixed bounds, speaking Glow runes (`+$`, `|%`, `++`, `~|`,
  `?>`) and lowering directly to native Grain Mirror-Rye
  ([`../context/SILO_TECHNIQUE.md`](../context/SILO_TECHNIQUE.md)).
- **Any claim that Kresfa is upstream Sui Move.** Kresfa honors Sui Move's
  linear resource craftsmanship under its own revived Chapter D name (`kresfa`)
  and sovereign Mycelium consensus.

**Sources (public study doorways):** Sui Move language documentation, Move Book,
and public repository (<https://github.com/MystenLabs/sui>, Apache-2.0), studied
freely with gratitude while all Grain code is written fresh beneath our own
names.

---

**Myofascia Home:** [Tree Root](../README.md) -> [Gratitude](README.md) ->
[Kresfa Seventh Language](../languages/kresfa/README.md) ->
[Sui Move](sui-move.md)
