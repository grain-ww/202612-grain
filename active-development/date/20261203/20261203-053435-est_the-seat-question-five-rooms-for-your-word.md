# The Seat Question -- Five Rooms For Your Word

**Language:** EN
**Stamp:** `20261203.053435` (EST)
**Voice:** Reya (Gauge + Radiant, Teacher at the door)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Proposed (`Room: checkable` for every count below, read by
`ring_census` at commit 705; each seat stays as it reads today until your
word)
**Kin:** [`modules/README.md`](../../../modules/README.md) (the ring table) --
[`modules/fusion/ring_census.kyri`](../../../modules/fusion/ring_census.kyri) --
[`modules/fusion/ring_census.rye`](../../../modules/fusion/ring_census.rye)

---

```
        ring 4   canvas - studio - market - apps
        ring 3   weaves - tables
        ring 2   identity - wire
        ring 1   isolation - crypto - gates
        ring 0   boot - memory
        -----    and where do these five places sit?
```

## How To Answer

The ring table of the module door seats 24 rooms in five rings, lowest
first. Five more places stand with an unclear seat, and the ring census that
landed with this page asks you for each. Answer each with one word. A silence
reads as **hold**, and the seat stays as it reads today.

| Item | The place | What the tree says today | Words |
|---|---|---|---|
| R1 | `modules/vantage/` | the ring 2 row names it inside the parentheses of Comlink, and the room stands by itself | **two** or **four** |
| R2 | `modules/pond/apps/` | a part of Pond, ring 1; 59 of the 101 climbing links start in this one folder | **split** (a room of its own at ring 4) or **stay** |
| R3 | the six rooms of `languages/` | zero seats in the table; the compiler and the runner hold seven links into the rooms | **spine** (beneath ring 0) or a ring for each |
| R4 | `terrarium/` | zero seats in the table; the fail-stop law pairs it with ring 0 | **beside** (`src/` at ring 0 and the host glass at ring 4) or one ring |
| R5 | the files that stand directly in `modules/` (the bridge of Vantage and Tablecloth among them) | zero seats | **four** or a ring |

A reply such as *R1 four, R2 split, R3 spine, R4 beside, R5 four* answers the
page.

## Why A Seat Matters

A Rye file imports only its own subtree, so a room reaches a sibling room
through a tracked link, and the links are the edges between rooms. A link
that climbs makes a lower room lean on a higher one: the floor then rests on
the ceiling. The census holds the count of climbing links for each pair of
rooms as a ceiling that only falls. A seat decides which way a link runs, so
five open seats leave some links unread: they hang loose until you answer.

## What The Census Reads Today

The tree holds 346 tracked links, and 300 of them start in one of 33 rooms.

| Where the 300 links land | Links |
|---|---:|
| a room of a higher ring (they climb) | 101 |
| a room of a lower ring | 94 |
| another room of the same ring | 20 |
| their own room | 30 |
| a place outside the rooms (tools, the cold archive, root pages) | 46 |
| a room while one of the two seats is open (they hang loose) | 9 |

The 101 climbing links stand in 13 pairs of rooms:

| From (ring) | To (ring) | Links |
|---|---|---:|
| `blaze` (3) | `apps` (4) | 25 |
| `pond` (1) | `brushstroke` (4) | 20 |
| `pond` (1) | `apps` (4) | 13 |
| `pond` (1) | `market` (4) | 13 |
| `comlink` (2) | `blaze` (3) | 9 |
| `pond` (1) | `flare` (3) | 5 |
| `pond` (1) | `comlink` (2) | 4 |
| `comlink` (2) | `apps` (4) | 3 |
| `pond` (1) | `blaze` (3) | 3 |
| `tablecloth` (3) | `market` (4) | 2 |
| `vantage` (2) | `market` (4) | 2 |
| `blaze` (3) | `market` (4) | 1 |
| `pond` (1) | `kumara` (2) | 1 |

Every one of the 59 links that climb out of `pond` starts in `pond/apps/`.
Of the 25 links from `blaze` to `apps`, 24 are corpus pages and one is code.

## What Each Answer Moves

`ring_census ask` reads the tree again with each asked seat in place.

| With this answer alone | Links that climb | Links that hang loose |
|---|---:|---:|
| today | 101 | 9 |
| R1 **four** | 99 | 9 |
| R2 **split** | 42 | 9 |
| R3 **spine** | 108 | 0 |
| R4 **beside** | 101 | 9 |
| R5 **four** | 101 | 9 |
| all five together | 47 | 0 |

R3 raises the count because it reads the links that hang loose today: seven
of them run from a language up into a room (six into `tally`, one into
`resonance`), and two run from a room down into a language. R4 and R5 move
zero links today; the answer seats the rooms for the links to come.

With all five answers the 47 links that still climb are the work that
remains: `blaze` to `apps` 25, `comlink` to `blaze` 9, the languages to
`tally` 6, `comlink` to `apps` 3, `tablecloth` to `market` 2, `blaze` to
`market` 1, and one language to `resonance` 1.

## How It Was Measured

The program reads each tracked link (mode 120000 in the index of git), folds
the text of its target against the folder of the link, and finds the room
and the seat at each end. Each link is read one hop: a link to a link is two
edges, and each is counted where it stands. Eleven links of the tree are
such chains. The research reading of `20261202` followed each chain to its
end and read 103 climbing links with the languages beneath ring 0; read hop
by hop under the same seats, the count is 108. A shell reading of the same
rule agrees with the program on all 19 pairs.

## Amendment -- The Steward's Word Of `20261203` Answers The Seats

The steward's word of `20261203` approved the loop's best path for every
question that waited, and the seats read: *R1 four, R2 split, R3 spine, R4
beside, R5 four*. With all five, 47 links climb and zero hang loose. The card
*Seats answered in the ring table* turns each ask row into a seat row, says
the same seats in the ring table of `modules/README.md`, and records the new
reading as the census's own first reading, so the seven links that R3 shows
climbing from a language into `tally` and `resonance` stand as debts with
ceilings. Each pair that still climbs becomes a card, smallest first. The
reasons stand in the best-path ledger of the floor project. The words above
stand as first written.

## What Happens After Your Answers

Each answer becomes a seat row of the table, and its ask row leaves. The
ring table of the module door says the same seat in the same commit. The
census records each fall with `emit`, and the pairs that still climb become
cards, smallest first. This page stays as the record of what was asked and
what was answered.

---

*May each room know the floor it stands on, and may each floor rest on what
lies beneath it.*
