# Bloom Eighth-Grader Walkthrough: Reading, Writing, & Checking Clear-Written Glow (`Geode #186/186`)

**Language:** EN
**Stamp:** `20261215.170105` (EST -- Section `2` / Quest `29` / Orbit `148` / Scorpio `2,213`, Geode `#186/186`)
**Voice:** Teacher Reya / Kyri (Teacher at the Door + Radiant Twilight)
**Style:** Bloom Beginner-to-Veteran Walkthrough (`0.0%` affirmative Radiant prose, pure 7-bit ASCII, `<= 80` cols)
**Home:** [Tree Root (`README.md`)](../../README.md) &middot; [Operator Geode (`docs-geode/README.md`)](../README.md) &middot; [Clear-Written Canon (`context/CLEAR_WRITING.md`)](../../context/CLEAR_WRITING.md) &middot; [62-Page Glow Rune Atlas](../api/runes/README.md) &middot; [Bloom Art of Programming (`00..12`)](../../modules/apps/bloom/art-of-programming/README.md)

---

## 1. Welcome to Your First Clear-Written Glow Program

Every single one of Grain's **`894+` living `.glow` files** obeys one warm
standard written in [`context/CLEAR_WRITING.md`](../../context/CLEAR_WRITING.md):
an eighth-grader opening
[Bloom Art of Programming](../../modules/apps/bloom/art-of-programming/README.md)
and a veteran systems engineer read the exact same code straight from top to
bottom.

Three simple promises make that real on bare metal:

1. **Plain Vowel-Bearing Names (`0/0` Zero-Cryptic Wall):** Struct fields,
   parameters, and local bindings spell full English words (`rooms`, `files`,
   `twins`, `shard-id`, `reply-count`), verified by
   [Geode `#184`](../architecture/clear-written-glow-zero-cryptic-repo-wide.md).
2. **Teacher-at-the-Door `::` Headers (`0/0` Zero-Boilerplate Wall):** Every
   `++` arm opens with one concise `<= 80`-col `::` sentence explaining what it
   computes and guards, verified by
   [Geode `#185`](../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md).
3. **Plain-English Refusal Cords (`~|`):** Every `?>` assertion sits right below
   a clear kebab-case refusal message (`'shard-count-must-be-positive'`).

---

## 2. Read a Real 28-Line Clear-Written Glow Core Line by Line

Open [`languages/glow/std/core.glow`](../../languages/glow/std/core.glow) or
follow this mini garden-watering gate using five core runes from our
[62-Page Glow Rune Atlas](../api/runes/README.md):

```text
:: 20261215.170105-est -- Bloom Garden Watering Gate (.glow).
:: Keeps daily plant watering within safe inclusive bounds (1..50 liters).
/! 65536
::
:: Garden reading record:
::   liters : requested water volume for today
::   floor  : minimum safe liters for the bed
::   limit  : maximum safe liters for the bed
+$ garden [liters=@ud floor=@ud limit=@ud]
::
|%
:: Clamp requested water liters safely between floor and limit.
++ safe-liters
|= [reading=garden]
^- @ud
~| 'garden-bounds-inverted'
?> (lte reading.floor reading.limit)
?: (lth reading.liters reading.floor)
  reading.floor
?: (gth reading.liters reading.limit)
  reading.limit
reading.liters
--
```

Look up each rune directly in our clickable Atlas:

| Rune | Spoken | Role in This Gate | Clickable Atlas Door |
|---|---|---|---|
| `+$` | `lusbuc` | Declares `garden` struct with plain vowel-bearing fields | [`+$` `lusbuc`](../api/runes/lusbuc.md) |
| `\|%` | `barcen` | Opens the multi-arm pure module core | [`\|%` `barcen`](../api/runes/barcen.md) |
| `++` | `luslus` | Names one arm right beneath its `::` teacher sentence | [`++` `luslus`](../api/runes/luslus.md) |
| `\|=` | `bartis` | Declares typed inputs (`reading=garden`) | [`\|=` `bartis`](../api/runes/bartis.md) |
| `^-` | `kethep` | Promises the exact `@ud` return shape | [`^-` `kethep`](../api/runes/kethep.md) |
| `~\|` | `sigbar` | Names the plain refusal reason if a guard trips | [`~\|` `sigbar`](../api/runes/sigbar.md) |
| `?>` | `wutgar` | Enforces `floor <= limit` before clamping | [`?>` `wutgar`](../api/runes/wutgar.md) |
| `?:` | `wutcol` | Chooses cleanly between low, high, and in-range branches | [`?:` `wutcol`](../api/runes/wutcol.md) |
| `--` | `hephep` | Closes the pure core cleanly at column `1` | [`--` `hephep`](../api/runes/hephep.md) |

---

## 3. Four Live Commands Every Bloom Learner Runs on Metal

From the root of your `grain` repository, run these four calm commands to check
style, lower Glow to zero-`-lc` Rye, and confirm the repo-wide dual wall:

```sh
./tools/.build/grain-ww tidyup check languages/glow/std/core.glow
./tools/.build/grain-ww glow lower languages/glow/std/core.glow --check
./tools/.build/grain-ww service proseclear --selftest
./tools/.build/grain-ww service prosegate --selftest
```

Every `GREEN` or `OK` line confirms your machine just compiled and audited pure
Clear-Written Glow directly into zero-`-lc` native code!

---

## 4. Where to Go Next on Your Learning Trail

1. **Start From Chapter `00`:** Follow all `13` hands-on lessons in
   [Bloom Art of Programming (`00..12`)](../../modules/apps/bloom/art-of-programming/README.md).
2. **Explore All `48` Live Runes:** Browse all `13` families and `62` pages of
   the [Glow Rune Atlas](../api/runes/README.md).
3. **Author Your Own Production `.glow` Bion:** Continue into
   [`012-authoring-production-glow-bions.md`](012-authoring-production-glow-bions.md)
   and the [Clear-Written Canon](../../context/CLEAR_WRITING.md)!

---

*Return home:* [Tree Root (`README.md`)](../../README.md) &middot; [Operator Geode (`docs-geode/README.md`)](../README.md) &middot; [Clear-Written Canon](../../context/CLEAR_WRITING.md) &middot; [62-Page Glow Rune Atlas](../api/runes/README.md) &middot; [Bloom Curriculum](../../modules/apps/bloom/art-of-programming/README.md)
