# Kakoune -- Mawww (Maxime Coste), Selection-First Modal Editing

**Honors:** Maxime Coste (`mawww`) and the Kakoune contributors, who showed that
a modal text editor grows clearer, more composable, and more joyful when every
command works **object first, verb second** over first-class multiple
selections.

**Role for us:** Kakoune's interactive grammar is the direct inspiration for
**Conifer** (`con`), Grain's self-hosted TAME terminal pond skate editor built
over Caravan and Tally (`modules/vantage/` + `modules/conifer/`), keeping pure
7-bit ASCII clarity and zero `ncurses` dependency.

**What we carry (studied clean-room)**

- **Selection-first grammar (`object -> verb`).** Selecting text visibly ahead
  of applying an operator makes every edit immediate, inspectable, and easy to
  teach.
- **Multiple selections as one primitive.** Filtering, splitting, rotating, and
  editing many cursors at once replaces whole categories of ad-hoc macro loops
  with one orthogonal algebra.
- **Composable orthogonality.** Small keys compose cleanly across normal,
  insert, goto, view, and prompt modes rather than piling up special-case
  bindings.
- **Client-server simplicity.** Separating buffer state from display clients
  harmonizes naturally with Grain's single-brain `Vantage` and dumb-glass
  `Terrarium` architecture.
- **Zero hidden modal magic.** Live visual feedback on selections and key hints
  keeps both beginners and seasoned builders confident on every keystroke.

**What we leave**

- **Kakoune's C++ implementation and `ncurses` layer.** Every line of `con`
  (Conifer) is authored clean-room in Rye and Glow under TAME fixed bounds,
  speaking raw ANSI / PTY streams over Caravan and Tally
  ([`../context/SILO_TECHNIQUE.md`](../context/SILO_TECHNIQUE.md)).
- **Any claim that `con` is upstream Kakoune.** Conifer honors Kakoune's
  selection-first elegance under its own command name (`con`) and sovereign
  TAME runtime.

**Sources (public study doorways):** Kakoune's public design documentation,
interactive keybinding reference, and source repository
(<https://github.com/mawww/kakoune>, Unlicense / public domain), studied freely
with gratitude while all Grain code is written fresh beneath our own names.

---

**Myofascia Home:** [Tree Root](../README.md) -> [Gratitude](README.md) ->
[Kakoune](kakoune.md)
