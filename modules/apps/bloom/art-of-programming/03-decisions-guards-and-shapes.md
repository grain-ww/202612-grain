# 03 -- Decisions, Guards, and Shapes (`?:`, `?>`, `$:`)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 02](02-your-first-pure-glow-gate.md).

---

## 1. Making a Safe Choice (`?:`)

On your Mac keyboard, `?` (`Shift` + `/`) begins every question rune in Glow. **`?:`** asks a yes/no question and picks one of two branches:

```text
|=  level=@ud                                           ::  audio volume input
^-  @ud                                                 ::  safe output <= 100
?:  (lte level 100)  level  100                         ::  cap loud spikes!
```

## 2. Guarding Boundaries (`?>`) and Grouping Shapes (`$:`)

- **`?>`** (*positive assertion guard*): refuses to proceed unless a safety fact holds (`?>  (lte bytes 1200)`).
- **`$:`** (*record shape*): bundles related fields into one named blueprint (like `{ sender, stamp, message }`) with a fixed byte layout in memory.

Open [`languages/glow/std/comlink-prelude.glow`](../../../../languages/glow/std/comlink-prelude.glow) and [`languages/glow/std/core.glow`](../../../../languages/glow/std/core.glow) in any text editor to see these runes working together in Clear-Written Glow!

---

## 3. Clear-Written Guards & Shapes Drill

Every `?>` guard pairs with a plain-English `~|` refusal cord (`~| 'shard-count-must-be-positive'`) and every `+$` / `$:` field carries a clear vowel-bearing English name under [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md). Explore [`?:` (`wutcol`)](../../../../docs-geode/api/runes/wutcol.md), [`?>` (`wutgar`)](../../../../docs-geode/api/runes/wutgar.md), [`~|` (`sigbar`)](../../../../docs-geode/api/runes/sigbar.md), and [`$:` (`buccol`)](../../../../docs-geode/api/runes/buccol.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md), then verify `core.glow` live with `./tools/.build/grain-ww tidyup check languages/glow/std/core.glow`!

Next: **[04 -- Plain Names for Powerful Rooms (The Comlink Way)](04-plain-names-for-powerful-rooms.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
