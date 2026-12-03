# Reading the Slug Census -- which hits stand, and what a row and a refusal ask

**Language:** EN
**Stamp:** `20261202.155251` (EST)
**Voice:** Kyri
**Style:** Teacher warmth over Gauge numbers, Radiant (`0.0%` prose negation,
verified by `grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the commands, the counts, and the
refusals below are checkable today; the sweeps that flip the rows are vision
until their cards read GREEN)
**Source:** `modules/fusion/slug_census.rye` and its three tables
(`slug_census.kyri`, `garden_census.kyri`, and `languages_census.kyri`), read
on `20261201` at the first reading of the debride of the old council shape and
of the garden molt, and on `20261202` at the first reading of the languages.

---

## What the Census Reads

A shape that retires leaves its names behind: slugs in comments, numbers in
printed lines, thresholds in tests, and words in docs. A blanket replace would
harm the other uses of the same number, so the census reads each hit and holds
it to a ledger. Three kinds of text drive it, all in
[`slug_census.kyri`](../../modules/fusion/slug_census.kyri):

- **Forms.** A `lit` form is a literal substring, a `litci` form is a literal in
  any case, and a `word` form is a number or name that stands apart from
  letters, digits, and underscores. A form may name a **context**: the line
  must also hold one of its words (a threshold counts only on a line about the
  council). Each form belongs to a **class**, and the classes have an order.
- **Path rules.** `skip-path` leaves a whole tree out (the cold archive, the
  vendored toolchain, the assets, and the books), `elder-path` names the room
  that rests whole, and `instrument-path` names the files that name the old
  shape by design (the debride project, and this tool). A name that opens with
  a stamp keeps every word. The elder room and the stamped names are counted and
  left as written.
- **The ledger.** One `file` row for each living file with hits.

The program takes a **list**, one file for each line: a path, or a line of
`git ls-files -s` (a mode, a hash, a stage, a tab, and the path). A link (mode
`120000`) follows its target, so the census counts it and reads the target
once. A binary file (a null byte in its first 4,096 bytes) is skipped.

A line is logged once, under the first class (in the order of the table) that
hit it. The log row holds the path, the line number, that class, every class
that hit, the fate of the file, and the form that hit first in the first class.
The log holds the form in place of the line, so it carries text that the seed
wall leaves alone.

## Run It

```
(git ls-files -s; git ls-files --others --exclude-standard) > /tmp/slug.list
tools/.build/slug_census check modules/fusion/slug_census.kyri /tmp/slug.list
tools/.build/slug_census report modules/fusion/slug_census.kyri /tmp/slug.list
```

`check` reads green or names each refusal. `report` prints, for each lane, the
open rows, the open hit lines, the lines that stand as legacy or unrelated, and
the counts of migrated and debrided rows, so a card that clears a lane reads
the lane at zero. `scan TABLE LIST OUT` writes the log of every hit line, and
`emit TABLE STAMP COMMIT LIST` records what stands now. The witness
[`slug_census_witness.rish`](../../tools/fusion/slug_census_witness.rish) runs
on every `witness_all` and takes about 12 seconds, and a scan of the whole tree
takes about 5 seconds.

## Read a Row

`file FATE LINES REASON PATH` holds the fate of one file, the number of hit
lines that the ledger records, a reason code (or a dash), and the path. A path
that runs past 80 columns continues on rows that open with a plus and a space,
and the pieces join with zero space between them.

| Fate | Meaning | What `check` reads |
|---|---|---|
| `open` | logged, and it waits for its sweep | the scan finds the recorded lines |
| `migrated` | the file speaks the new shape | the scan finds zero hit lines |
| `legacy` | the file keeps hits on purpose, with a reason | at most the recorded lines |
| `unrelated` | the hits belong to another subject, with a reason | at most the recorded lines |
| `debrided` | the file is gone behind the nib | the path is absent |

A `legacy` or `unrelated` row needs a reason code that a `reason` row names,
and every other row holds a dash. A person chooses each fate after reading the
hits, and `emit` only records what fell: a row that reaches zero hit lines
becomes `migrated`.

## Read a Refusal

| Name | What it says | What to do |
|---|---|---|
| `SlugUnlogged` | a file holds hits and its row is missing | read the hits, and prefer a clean file; a file that must name the old shape gets a row with a reason |
| `SlugRotted` | a file holds more hit lines than recorded (or a migrated file holds hits again) | remove the new hits |
| `SlugMended` | a file holds fewer hit lines than recorded | run `emit` to record the gain |
| `SlugGhost` | a row names a file that the scan lacks | the file moved or left; fix the row |
| `SlugNotDebrided` | a debrided row, and the file stands | the debride is still ahead |
| `SlugUnread` | a file is too large to read (1 MiB) | name its tree in a `skip-path` row |
| `AboveFirstReading` | the total passes the first reading | the count only falls |

A board raises its own count when a promoted card names an old file by its
old name. The ledger records that count on purpose: set the row to the new
number in the same commit, and let the fate become `legacy` with the reason
`board` (the history lines of the board are `legacy` with the reason `history`).

A malformed table is refused before the tree is read: `MissingFormat`,
`BadFormat`, `BadRow`, `BadFate`, `NoReason`, `UnknownReason`,
`StrayReason`, `DuplicateRow`, `UnknownClass`, `UnknownContext`,
`NoFirstReading`, and `TooMany` each name their own fault.

## What the Census Leaves Out

- Stamped names, the elder room, and the instrument files: counted or skipped,
  and left as written.
- The skipped trees: the census leaves them closed, so the vendored toolchain
  costs zero seconds.
- A binary file, and a link (its target stands in the list too).
- A file that the list lacks: the census reads only what the list names, so a
  new file counts once it is in the list (`git ls-files --others`).

## A Second Table: The Garden Census

One reader serves any table, and a second table counts the old word for a
garden. [`garden_census.kyri`](../../modules/fusion/garden_census.kyri) holds
its forms (the word in any case, the seam `init.arena`, the inherited type
`ArenaAllocator`, and the identifiers that carry the word), its classes
(`seam`, `inherited`, `prose`, `identifier`, and `stray`), its path rules, and
one row for each living file. Two rows of a table are new to the reader:

- `exempt lit TEXT` clears a line that holds the text. The garden table exempts
  the declaration `const garden = init.arena.allocator();` and the phrase
  "Grain's name for the arena allocator", so the lines that say a garden is
  Zig's arena allocator stand outside the count.
- `title TEXT` names what the table counts, and the writer opens its rows with
  it. A table that lacks a title keeps the head that it always had.

Run it as before, with the table of the garden:

```sh
(git ls-files -s; git ls-files --others --exclude-standard) > /tmp/garden.list
tools/.build/slug_census check modules/fusion/garden_census.kyri /tmp/garden.list
tools/.build/slug_census report modules/fusion/garden_census.kyri /tmp/garden.list
```

The first reading, taken at commit 645, holds 640 hit lines in 273 living files
(by first class: prose 324, seam 176, identifier 125, inherited type 14, and 1
stray), with 35 stamped lines and 10 elder lines kept whole. A *stray* is a
fragment that spells the word across two words, as in `ParenAccepted`; a person
marks it `unrelated` with the reason `fragment`. The refusals keep the names of
the slug census (`SlugUnlogged`, `SlugRotted`, and the rest), since one reader
serves both tables, and the sweeps of the garden molt flip the rows of this
table lane by lane.

## A Third Table: The Languages Census

When Husk joined the small languages, the elder count of the spine (five) and
the elder lists that end with Brix and Kyri had to read six in living files.
[`languages_census.kyri`](../../modules/fusion/languages_census.kyri) holds the
forms (the label of the spine, the count words, and the adjacent renderings of
the elder list, in two classes: `count` and `list`), its path rules, and one
row for each living file that held a form at the first reading (39 hit lines in
33 files). A sweep read each line, reworded it, and let `emit` record the fall:
26 rows read `migrated`, six rows read `legacy` with the reason `history` (a
checkpoint entry and five old project pages that tell what stood), and one row
reads `unrelated` with the reason `meaning` (a list of file kinds under a width
gate). The wall stands at zero open rows, and the hub
[`languages_census_witness.rish`](../../tools/fusion/languages_census_witness.rish)
holds it, together with the sweep's outcome (the twins of the rule cards and of
the scoped guides agree, and the doors name six).

---

## Rooms

`Room: checkable` -- the commands, the refusals, and the first reading
(387 hit lines in 110 living files). `Room: vision` -- the fates other than
`open`, until the sweep cards land and the witness reads GREEN.

## Kin

  -- the slugs, the fates, the proofs, and the order of the sweeps.
- [`reading-the-build-census.md`](reading-the-build-census.md) -- the sibling
  census of the modules that build.
- [`../../modules/fusion/README.md`](../../modules/fusion/README.md) -- the
  modules that hold the censuses.

---

*May every hit find its fate, and may the count fall by reading.*
