# The Themes of the Sky -- A Grid of 25 Cells

**Language:** EN
**Stamp:** `20261201.134056` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Generated (`Room: checkable` -- written by `sky_themes emit` from
[`sky_themes.kyri`](../../modules/comlink/sky_themes.kyri), and a hub holds this
page equal to its generator)
**Model:** [the sky page](../../active-designing-2/sky-of-five-ranks.md)

---

## What the Grid Names

The grid holds 25 cells that name the points of the sky. A cell crosses
an outer element with an inner one, and a lunar mansion of the roster stands
in each cell. Two readings use the grid. The **quest** reading names the 75
movements of a quest by the place of that quest in its section, and a loop
prompt names the quest theme. The **planet** reading names a planet of a
galaxy by its star digit and its planet digit.

## How a Number Finds Its Cell

The number `n` of a point is the commit count minus one, from 0 to 9374. The
geometry ([`topology.rye`](../../modules/comlink/topology.rye)) decodes `n` into
digits with the galaxy digit lowest. A reading takes an outer digit and the
planet digit, and its cell is five times the outer digit plus the planet digit.

| Reading | Outer digit | Inner digit | Cell |
|---|---|---|---|
| planet | star digit, `(n div 15) mod 5` | planet digit, `(n div 75) mod 5` | `5 * outer + inner` |
| quest | moon digit, `(n div 375) mod 5` | planet digit, `(n div 75) mod 5` | `5 * outer + inner` |

The planet cell is the outfit seat of the geometry, and the quest cell is
`(n div 75) mod 25`. In a chapter of 9375 numbers each cell wears 375 numbers
in each reading.

## The Elements

The five elements stand in this order: air, earth, fire, water, aether. Cell
`5a + b` crosses element `a` (the outer) with element `b` (the inner), so the
first five cells cross the first element with each element in turn and the
last cell crosses the last element with itself.

## The Grid

| Outer / inner | air | earth | fire | water | aether |
|---|---|---|---|---|---|
| **air** | Krittika | Rohini | Mrigashira | Ardra | Punarvasu |
| **earth** | Pushya | Ashlesha | Magha | Phalguni | Hasta |
| **fire** | Chitra | Swati | Vishakha | Anuradha | Jyeshtha |
| **water** | Mula | Purva Ashadha | Uttara Ashadha | Shravana | Dhanishta |
| **aether** | Shatabhishak | Bhadrapada | Revati | Ashvini | Linengrow |

## The Cells

| Cell | Outer | Inner | Mansion | Theme |
|---|---|---|---|---|
| 0 | air | air | Krittika | Krittika |
| 1 | air | earth | Rohini | Rohini |
| 2 | air | fire | Mrigashira | Mrigashira |
| 3 | air | water | Ardra | Ardra |
| 4 | air | aether | Punarvasu | Punarvasu |
| 5 | earth | air | Pushya | Pushya |
| 6 | earth | earth | Ashlesha | Ashlesha |
| 7 | earth | fire | Magha | Magha |
| 8 | earth | water | Phalguni | Phalguni |
| 9 | earth | aether | Hasta | Hasta |
| 10 | fire | air | Chitra | Chitra |
| 11 | fire | earth | Swati | Swati |
| 12 | fire | fire | Vishakha | Vishakha |
| 13 | fire | water | Anuradha | Anuradha |
| 14 | fire | aether | Jyeshtha | Jyeshtha |
| 15 | water | air | Mula | Mula |
| 16 | water | earth | Purva Ashadha | Purva Ashadha |
| 17 | water | fire | Uttara Ashadha | Uttara Ashadha |
| 18 | water | water | Shravana | Shravana |
| 19 | water | aether | Dhanishta | Dhanishta |
| 20 | aether | air | Shatabhishak | Shatabhishak |
| 21 | aether | earth | Bhadrapada | Bhadrapada |
| 22 | aether | fire | Revati | Revati |
| 23 | aether | water | Ashvini | Ashvini |
| 24 | aether | aether | Bharani | Linengrow |

## The Default Row

Cell 24 (aether crossed with aether) wears the theme **Linengrow**
in place of its mansion, Bharani. The default row stands in the table,
and the steward can name another cell or another theme there; this
page follows the table.

## Three Readings

| Commit | n | Quest cell | Planet cell |
|---|---|---|---|
| 640 | 639 | 8: earth x water, Phalguni | 13: fire x water, Anuradha |
| 675 | 674 | 8: earth x water, Phalguni | 23: aether x water, Ashvini |
| 9375 | 9374 | 24: aether x aether, Linengrow | 24: aether x aether, Linengrow |

Commit 640 seated the sky project, commit 675 is the first Linengrow capstone,
and the last row is the last commit of the chapter.

## Regenerate

`sky_themes emit` writes this page from the table, `sky_themes page-check`
holds the committed page to it, and `sky_themes answer N` reads one number.
The program is [`sky_themes.rye`](../../modules/comlink/sky_themes.rye), and
[`calfive_wheel.rye`](../../modules/sundial/calfive_wheel.rye) prints
the two cell numbers of a commit count through it (`grain-ww round-load`).
