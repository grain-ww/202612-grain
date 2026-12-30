# The Sky of Five Ranks -- Galaxies, Stars, Planets, Moons, and Satellites

**Language:** EN
**Stamp:** `20261201.105700` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: mixed` -- the seated 405 sky and the five-rank sky
`sky_375`, with their arithmetic, stand checkable in
`modules/comlink/topology.rye`, the Calfive wheel reads each commit count as
a point of it in `modules/sundial/calfive_wheel.rye`, and the theme table
stands in `modules/comlink/sky_themes.rye`; the council of 375 seats stands
in `modules/comlink/council_375.rye` with a parity witness beside its elder,
its testnet and its peer constellation stand beside their elder twins, the
consumers of the sky (settlement, the tablecloth, the pond apps, the keys of
kumara, and the views of Vantage) read their numbers from the geometry, and the
Linengrow capstone ritual stands in `modules/sundial/capstone_ritual.rye`; the
join of two 375-seat ballot boxes and the issue of satellites by their moons
are vision until their witnesses stand)
**Shelf:** seats and custody

---

## What It Is

A **sky** is a number space in which each identity is one point. The point's
number tells everything that a router needs: its rank, its sponsor, and the
peers that it reaches. The seated sky has three ranks (galaxy, star, planet)
and 405 council seats. The design on this page grows it to **five ranks** whose
sizes are 15, 75, 375, 1,875, and 9,375, which are exactly the periods of the
Calfive wheel (orbit, quest, journey, section, chapter). The sky and the
calendar then share one number: the position of a movement in its chapter is
the address of a point in the sky.

Three laws shape the design.

- **Every rank nests in the one above it.** A galaxy is also a star, a planet,
  a moon, and a satellite; a star is also a planet, a moon, and a satellite.
  A point wears each lower rank as an outfit of itself.
- **A sponsor is read from the number.** The sponsor of a point is its number
  modulo the size of the rank above it, so a parent is found by arithmetic and
  a registry stays unneeded.
- **The sky is closed and countable.** Each rank has a fixed fan-out of five
  (fifteen at the top), so the whole space has an exact size, and a satellite
  is issued only by its moon.

## The Shape Today

Checkable in `modules/comlink/topology.rye` (a parametric `Sky` with a
council instance and a compass instance):

| Fact | Reading |
|---|---|
| council sky | 15 galaxies x 3 stars x 9 planets |
| point numbers | 405, one for each planet (galaxies and stars among them) |
| number layout | galaxy is the lowest digit, then star, then planet |
| sponsor | number modulo the star count, then the galaxy count |
| outfit | a galaxy wears the star and planet roles of itself |
| council law | `243/405` is exactly 3/5 and `324/405` is exactly 4/5 |

## The Five Ranks

Checkable in `modules/comlink/topology.rye` as `sky_375` (slug
`d15-5-5-5-5-9375`; its selftest sweeps all 9,375 points):

| Rank | Per parent | Total | Period | Proper |
|---|---|---|---|---|
| galaxy | 15 | 15 | orbit, 15 | 15 |
| star | 5 | 75 | quest, 75 | 60 |
| planet | 5 | 375 | journey, 375 | 300 |
| moon | 5 | 1,875 | section, 1,875 | 1,500 |
| satellite | 5 | 9,375 | chapter, 9,375 | 7,500 |

A **proper** point is one whose highest rank is this one: numbers below 15 are
galaxies, numbers from 15 to 74 are stars, and so on to the satellites. The
totals count each rank inclusively, so the 375 planets include the 75 stars,
and the 75 stars include the 15 galaxies.

The council keeps its two exact laws on the planets. Of 375 seats, `225` is
exactly 3/5 and `300` is exactly 4/5, so the routine tier and the
constitutional tier stay free of rounding.

Checkable: `modules/comlink/council_375.rye` decodes each seat through the
geometry (the galaxy is the lowest digit), holds the ballot box in six words of
64 bits with the nine spare bits at zero, and reads 225 for the routine tier and
300 for the constitutional tier; it refuses by name a duplicate ballot, a seat
past the council, a spare bit that is set, and a tally one short of a tier.
Two piers that collected ballots apart join by `OR` (`join`): a second set of
six words keeps the direction of each ballot, so a ballot against stays on its
side, and a tier or a proposal that differs, a seat that voted both ways, a
spare bit, and a yes bit lacking its vote are each refused by name.
`modules/comlink/council_parity.rye` casts the same ratio of votes in the elder
council and in this one (every fifteenth from 0 to 15, in both tiers) and reads
one verdict, and the bion `tools/comlink/council_five_witness.rish` plants
ten faults in copies of the source and reads each as RED. The testnet
`modules/pond/testnet/council_375_testnet.rye` (15 piers of 25 seats, quorums
of 225 and 300, a conserved settlement, a signed rollout) and the peer
constellation `modules/comlink/constel_375_discovery.rye` (signed peer cards,
and at most five hops between any two of the 375 seats) each stand with a
bion that plants five faults.

The consumers stand in a third bion,
`tools/comlink/sky_consumers_witness.rish`.
The programs that seat a world once carried the numbers of the compass sky (a
star at 27, a planet at 267, a point at 500) and read a wrong sponsor in the
seated sky, so each now asks the geometry for its numbers, the council skies
take the size of each body from the sky they load, and the seat nakshatra of the
astrology library names its seats whole in the seated sky and folded (one
Phalguni, one Bhadrapada) in a sky of five ranks. The bion builds and runs
17 of them in the seated sky, holds three fixtures equal to their generators
byte for byte, reads the constel net fixture a second way with an awk count,
seats a pen whose seated sky is `sky_375` and runs 22 consumers in it (with the
keys of kumara and the views of Vantage), and plants six faults that each read
RED. The constel net reader (its fixture holds the planet of the seated sky)
stands outside the pen until its card lands. The laws of the geometry read their
numbers from the seated sky, so the selftest of `modules/comlink/topology.rye`
reads GREEN in the seated sky and in a pen of the whole switch (five stars to a
galaxy, five planets to a star, and 9,375 points), which the bion runs too.

## One Number, Read Two Ways

A point's number `n` runs from 0 to 9,374. Its digits, lowest first:

| Digit | Reads | Range | In the calendar |
|---|---|---|---|
| `n mod 15` | galaxy | 0..14 | the sign (the fund is 14) |
| `(n div 15) mod 5` | star | 0..4 | the orbit in its quest |
| `(n div 75) mod 5` | planet | 0..4 | the quest in its journey |
| `(n div 375) mod 5` | moon | 0..4 | the journey in its section |
| `(n div 1875) mod 5` | satellite | 0..4 | the section in its chapter |

The sponsor chain follows the same arithmetic. A satellite's moon is its
number modulo 1,875, that moon's planet is the result modulo 375, then modulo
75 for the star, then modulo 15 for the galaxy. Satellite 7,777 climbs through
277, 277, 52, and 7.

The calendar reads the same number from the other end. The commit count minus
one is `n` (modulo 9,375), so the movement at hand is the satellite with that
number, and the star and quest that hold it read straight from the digits.
At commit 640 the number is 639: galaxy 9 (Capricorn), star 39 (orbit three of
five in its quest), planet 264, moon 639.

Checkable: `grain-ww round-load` prints this reading for the commit count at
hand (the point, the place in each period, the two cells of the theme grid, and
the distance to the next capstone), and `grain-ww round-load 640` reads any
count from 1 to 4,294,967,296. A count of zero stands before the first
movement, so the wheel refuses it. The selftest of
`modules/sundial/calfive_wheel.rye` decodes all 9,375 counts of the chapter
against the geometry above and holds the text of four readings (commits 1,
640, 675, and 9,375).

## Linengrow Closes Every Quest

Star 74 is the fifth star of the the fund galaxy (galaxy 14), and it carries the
name `~linengrow`. Its number is 14 plus 15 times 4, so it falls on the last
orbit of a quest, and the movement that holds it is the 75th of that quest
(the commit count is a multiple of 75). That movement is also a the fund movement,
because 74 modulo 15 is 14. Linengrow therefore repeats as the fund's movement once
in five orbits, and each quest closes on it: 125 times in a chapter.

The five planets of `~linengrow` are numbers 74, 149, 224, 299, and 374, and
the last of them is the last planet of the sky.

Checkable: the wheel holds the predicate (the count is a multiple of 75, and
then the point is star 74 of galaxy 14), and `grain-ww round-load` names the
commit of the next capstone and the distance to it. The first capstone is
commit 675, and each later one follows 75 commits after the last.

## Themes of the Planets

Each galaxy holds 25 planets (five stars of five planets). Two readings name
them, and each reading has exactly 25 entries.

- **A grid of two elements.** The five elements stand in an order (air, earth,
  fire, water, aether, with the middle pair open to the steward). Planet cell
  `5a + b` wears the theme of element `a` crossed with element `b`: the first
  five are air crossed with each element, the next five earth crossed with each,
  and the last is aether crossed with aether.
- **The condensed mansions.** The 27 lunar mansions become 25 by folding each
  Phalguni pair and each Bhadrapada pair into one. Bhaga and Aryaman, the two
  gods of the Phalguni pair, inspire the single Phalguni together, and Ananta
  Shesha alone inspires the single Bhadrapada.

The 25 cells and the mansion of each stand once, in the generated page
[`sky-themes.md`](../docs-geode/architecture/sky-themes.md), which the program
writes from the table `modules/comlink/sky_themes.kyri` (the one source of the
grid). Each outer element crosses the five inner ones in turn, and the cells
follow the roster that this tree already uses (it starts at Krittika, as the
Taittiriya hymn does). The last cell, aether crossed with aether, holds
Bharani by the roster. It is the 25th planet of every galaxy and wears the
Linengrow theme by default, until the steward sets another.

A quest reads the same grid by its place in a section: the 25 quests of a
section take the 25 cells in order, so the first five quests are air crossed
with each element and the 25th is aether crossed with aether. The quest of
commit 640 is the ninth of 25, which reads earth crossed with water.

Checkable: the wheel prints the two cells of a count as numbers from 0 to 24.
The quest cell is the quest's place in its section (`(n div 75) mod 25`), and
the planet cell is five times the star digit plus the planet digit, the outfit
seat of the geometry. Commit 640 reads quest cell 8 (earth crossed with water,
the ninth of 25) and planet cell 13 (fire crossed with water, which holds
Anuradha). The names are a program as well: `sky_themes answer 639` reads
both cells of commit 640 with their names, the roster stands held to the seat
roster of the library (each Phalguni pair and each Bhadrapada pair folded
into one), the wheel takes its cell numbers from the same module, and a bion
holds the generated page equal to its generator.

## Decisions

- `20261201` -- the steward sets the sky to 15, 75, 375, 1,875, and 9,375
  points, five-fold below the galaxies, each rank nested in the one above.
- `20261201` -- the fifth rank is named the satellite, issued by its moon, and
  closed inside the count.
- `20261201` -- `~linengrow` is the fifth star of the the fund galaxy, and the
  aether-by-aether theme is Linengrow's until the steward says otherwise.
- `20261201` -- the steward approved a deep debride of the 405 topology: the
  slug `d15-5-5-375` replaces `d15-3-9-405`, every hit of the old slugs is
  logged and fated, and the old shape leaves the tree behind a walk-back nib.

## Open Asks

- Which order do the middle two elements take, and does the grid read the
  quest or the planet when a loop prompt names a theme?
- Which names do the other three stars of the the fund galaxy wear?
- Does a closed sky need adoption (a moon that hands its satellites to another
  moon), or does the number alone suffice?
- Which roster order serves the planets: the order of this tree or the modern
  almanac order, which moves the last cell?

## Perpetuated From

Zero elder rows flip with this page, because the design is new. The elder
sittings that touch the council sky (the proven-seat guest hammock, the steep
sitting, and the seam-season hammock) wait for the seats-and-custody shelf
pass, and their rows stay open in the ledger until that pass lands.
