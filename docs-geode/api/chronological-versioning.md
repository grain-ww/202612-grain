# Chronological Versioning (`YYYYMMDD.HHMMSS`) and Comlink Sprigs

**Language:** EN
**Stamp:** `20261202.154942` (EST)
**Voice:** Kyri
**Style:** Teacher at the Field setting, with Radiant warmth
**Status:** Living (`Room: checkable` -- project-wide versioning and naming standard)
**Myofascia Home:** [Tree Root](../../README.md) -> [Operator Geode](../README.md) -> [Glow Rune Book](glow-runes.md) -> [Glow Rune Atlas](runes/README.md) -> [Chronological Versioning](chronological-versioning.md)
**Companion Doors:** [Sheaf Family (`fas`)](runes/families/fas.md) | [`/~` (`fassig`)](runes/fassig.md) | [`/%` (`fascen`)](runes/fascen.md) | [`/*` (`fastar`)](runes/fastar.md) | [LEXICON](../../LEXICON.md) | [MAP](../../MAP.md)

---

## 1. Why Grain Rejects Semantic Versioning (`X.Y.Z`) Forever

Semantic versioning (`1.4.2`, `2.0.0-rc.1`) asks humans to argue over social labels (*"Is tightening a buffer bound a patch or a breaking major bump?"*) while hiding **when** an artifact was born.

Across **Glow**, **Rye**, **Rishi**, **Brix**, **Husk**, **Kyri**, and every Grain module, every version is a **one-clock chronological stamp**:

```text
YYYYMMDD.HHMMSS    (for example: 20261115.030000)
```

In filenames, a hyphen replaces the dot (`20261115-030000_short-sprig.md`).

### Three Engineering Guarantees of Chronological Stamps

1. **Monotonic Integer Ordering:** Strip the dot (`20261115030000` as `@u64`) or compare fixed-width ASCII strings byte-for-byte: **later is always strictly greater (`b > a`)**.
2. **Honest Compatibility via Witnesses & Verified Proof:** Instead of trusting a `1.x` badge to preserve your code, **Sheaf** ([`/~` (`fassig`)](runes/fassig.md) SHA3-256 nib pins) and **Rishi** parity witnesses test actual behavioral compatibility on metal.
3. **Instant Human Context:** Reading `sundial: version 20261115.030000` tells an operator to the exact second when that module's contract was last sealed.

---

## 2. Retiring Legacy Waymarks (`STOA`, `TUBE`) for Comlink Sprigs

Earlier chapters tagged milestones with cryptic 4-letter uppercase waymarks (`STOA`, `TUBE`, `HAWM`, `ZETA`, `SETU`, `LULU`, `JABS`). Those waymarks clashed with **[The Comlink Tendency](comlink-tendency.md)** (our living naming principle: reach first for a **Clear**, **Fun**, **Safe** plain word at whatever length its meaning wants) and **[Stamp and Name](stamp-and-name.md)** (*the stamp orders it; the name means it; count by measurement rather than baking sequence numbers into filenames*).

Living files, commits, witnesses, and boards use **plain, self-explanatory Comlink-tendency sprigs** (`glow-rune-book`, `sheaf-header-resolve`, `tally-ram-garden`, `blazepod-nvme-wal`) paired with chronological `YYYYMMDD.HHMMSS` stamps, indexed across [`LEXICON.md`](../../LEXICON.md) and [`MAP.md`](../../MAP.md). Historical 4-letter waymark fossils rest separately in private archive history outside the public seed.

---

## 3. Sheaf & Chronological Glow Runes

Chronological stamps pair directly with Glow's [`/` (`fas`)](runes/families/fas.md) Sheaf header family:

| Digraph | Spoken | Role in Chronological Builds |
|---|---|---|
| [`/~`](runes/fassig.md) | [`fassig`](runes/fassig.md) | Pins an immutable cryptographic SHA3-256 nib digest |
| [`/%`](runes/fascen.md) | [`fascen`](runes/fascen.md) | Pins a named `.brix` dependency course & chronological contract |
| [`/*`](runes/fastar.md) | [`fastar`](runes/fastar.md) | Embeds a SHA3-verified static asset with explicit aura |
| [`/=`](runes/fastis.md) | [`fastis`](runes/fastis.md) | Binds an audited Brix infusion alias override |
| [`/+`](runes/faslus.md) | [`faslus`](runes/faslus.md) | Imports verified pure gates and folds through Sheaf |
| [`/-`](runes/fashep.md) | [`fashep`](runes/fashep.md) | Imports named [`+$` (`lusbuc`)](runes/lusbuc.md) shapes through Sheaf |
| [`/$`](runes/fasbuc.md) | [`fasbuc`](runes/fasbuc.md) | Imports typed wire converters paired with [`;~`](runes/micsig.md) & [`;;`](runes/micmic.md) |

---

**Myofascia Home:** [Tree Root](../../README.md) -> [Operator Geode](../README.md) -> [Glow Rune Book](glow-runes.md) -> [Glow Rune Atlas](runes/README.md) -> [Chronological Versioning](chronological-versioning.md)
**Companion Doors:** [Sheaf Family (`fas`)](runes/families/fas.md) | [`/~` (`fassig`)](runes/fassig.md) | [`/%` (`fascen`)](runes/fascen.md) | [`/*` (`fastar`)](runes/fastar.md) | [LEXICON](../../LEXICON.md) | [MAP](../../MAP.md)
