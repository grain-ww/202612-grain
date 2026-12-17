# Urbit Hoon Style Guide -- `::` Comments, 80-Column Rhythm, and Vertical Flow

**Honors:** The Urbit Foundation and the authors and maintainers of the elder
**Hoon Style Guide** (`https://docs.urbit.org/hoon/style`), who refined a
distinctive, disciplined typography for two-character rune languages where code
reads smoothly down the page inside an 80-column frame.

**Role for us:** Grain's pure citizen language **Glow** (`.glow`) shares a
kinship of two-character ASCII runes (`/-`, `+$`, `|%`, `++`, `|=`, `^-`,
`=/`, `=.`, `|-`, `?>`, `~|`, `::`) compiled cleanly by our own self-hosted
`stage2_glowc`. Through **Silo Technique** and **TAME Guidance**, we adapt the
most readable, auditable disciplines from the Hoon Style Guide directly into
`modules/tidyup/` and our single-stranded `20/20` Husk model rules.

**What we carry (TAME-adapted clean-room for Glow)**

- **`::` (`colcol`) comment craft everywhere.** Every `.glow` file opens with
  a chronological `:: YYYYMMDD.HHMMSS-est -- ...` header block, and every `++`
  arm carries a concise `::` summary comment naming its role and refusal
  boundary.
- **80-column vertical rhythm.** Code lines and `::` comment lines stay
  strictly inside `<= 80` columns so two panes sit side by side on Carry RLCD
  and terminal displays.
- **Breathing comments (`::`).** Single `::` separator lines give logical
  sections calm visual breathing room while keeping consecutive empty `::`
  lines at zero (`glow_style_converter.glow` converts bare blanks cleanly).
- **Backstep vertical flow.** Fixed-arity runes (`=/`, `=.`, `~|`, `?>`) stay
  flush at the arm margin so code flows straight down instead of drifting right,
  while `??` and `|-` blocks indent cleanly by `2` spaces.

**What we leave**

- **Unbounded right-margin drift or obscure abbreviations.** Every Grain arm
  and comment prioritizes approachable clarity for both eighth-graders and
  principal systems engineers.
- **Verbatim prose from `docs.urbit.org`.** All rules, linter bions, and
  documentation are authored clean-room in Grain's own TAME and Radiant voice
  ([`../context/SILO_TECHNIQUE.md`](../context/SILO_TECHNIQUE.md)).

**Sources (public study doorways):** Official Urbit documentation at
`https://docs.urbit.org/hoon/style` and companion gratitude notes
[`Urbit.md`](Urbit.md) and
[`curtis-yarvin-hoon-and-nock.md`](curtis-yarvin-hoon-and-nock.md).

---

**Myofascia Home:** [Tree Root](../README.md) -> [Gratitude](README.md) ->
[`tidyup` Pulp Board](../active-pulp-ww/projects/tidyup-glow-style-ratchet-and-gratitude.md)
