# `modules/tidyup/` -- Joyful Glow Code Style Linter, Converter, & Ratchet (Ring 1)

**Language:** EN
**Stamp:** `20261214.204100` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Single-Strand Silo (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Ring Seat:** Ring 1 (`modules/fusion/ring_census.kyri`, beside `fusion` & `whackatool`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Modules](../README.md) ->
[`tidyup` Pulp Board](../../active-pulp-ww/projects/tidyup-glow-style-ratchet-and-gratitude.md) ->
[Glow Language](../../languages/glow/README.md) ->
[Gratitude](../../gratitude/README.md)

---

## 1. Inspiration & Clean-Room Gratitude

`modules/tidyup/` brings calm, joyful, mechanical clarity to every `.glow` file
in Grain. It draws clean-room inspiration from four beloved lineages honored in
[`gratitude/`](../../gratitude/README.md):

1. **[Marie Kondo](../../gratitude/marie-kondo.md)** (*KonMari*) -- warm
   inspiration for `tidyup`: holding each line in the light, asking whether it
   sparks clarity and joy, thanking what finished its service, and giving every
   piece one unmistakable home.
2. **[Urbit Hoon Style Guide](../../gratitude/urbit-hoon-style.md)**
   (`docs.urbit.org/hoon/style`) -- clean-room gratitude for `::` (`colcol`)
   comments, 80-column vertical rhythm, breathing `::` separator lines, and
   vertical backstep flow adapted under TAME Guidance for Glow.
3. **[Shukadeva & Patanjali's Ashtanga Yoga](../../gratitude/shukadeva-patanjali-ashtanga-yoga.md)**
   -- the *Yamas* and *Niyamas* in daily code stewardship: *Saucha*
   (cleanliness), *Tapas* (steady joyful discipline), *Svadhyaya* (honest
   self-study), *Santosha* (sufficiency), *Ahimsa* (careful zero-harm
   boundaries), and *Satya* (truthfulness).
4. **[Yukio Mishima](../../gratitude/yukio-mishima.md)** -- clean-room
   gratitude strictly for literary discipline, aesthetic precision, and
   wholehearted devotion to form and beauty, grounded firmly in *Ahimsa*.

---

## 2. TAME Glow Style Rules Enforced

- **Mandatory `::` File Header:** Every `.glow` file opens with chronological
  `:: YYYYMMDD.HHMMSS-est -- ...` summary comments.
- **Mandatory `::` Arm Comments:** Every `++` arm carries a concise `::`
  summary line directly above it naming its role and refusal boundary.
- **80-Column Spine:** Every code and `::` comment line stays inside `<= 80`
  columns for effortless side-by-side reading on Carry RLCD and terminals.
- **Breathing `::` Lines & Zero Trailing Whitespace:** Single `::` separators
  frame logical sections cleanly with zero consecutive empty lines and zero
  trailing whitespace.
- **Pure 7-Bit ASCII & Vertical Backstep Flow:** Pure 7-bit printable ASCII,
  flush fixed-arity runes (`=/`, `=.`, `~|`, `?>`), and crisp `2`-space nested
  blocks (`??`, `|-`).

---

## 3. Bions & Mirror-Rye Twins in This Room

| Bion | Pure `.glow` / Zero-`-lc` File | Mirror-Rye Twin | Role |
|---|---|---|---|
| `#728` | [`glow_style_linter.glow`](glow_style_linter.glow) | [`rye/glow_style_linter.rye`](rye/glow_style_linter.rye) | Pure `.glow` style linter (`hdr`, `over80`, `trail`, `dblb`, `nocmt`, `nona`) |
| `#729` | `glow_style_converter.glow` *(Taurus `1,682`)* | `rye/glow_style_converter.rye` | Pure `.glow` blank-to-`::` breathing converter & whitespace trimmer |
| `#730` | `tidyup_ratchet.rye` *(Gemini `1,683`)* | Imports both `rye/` twins | Repo-wide `.glow` style ratchet census + `grain-ww tidyup` CLI |

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Modules](../README.md) ->
[Docs Geode](../../docs-geode/README.md) ->
[Glow Rune Atlas](../../docs-geode/api/runes/README.md)
