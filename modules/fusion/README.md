# Fusion -- Content-Addressed Build DAG, Early-Cutoff Receipts, and `< 50 ms` Seed Projection

**Language:** EN
**Stamp:** `20261204.095155` (EST)
**Voice:** Kyri
**Style:** Gauge at Door, Radiant warmth
**Lineage:** [`../../active-designing/date/202608/20260825-173153_reprove-only-what-moved.md`](../../active-designing/date/202608/20260825-173153_reprove-only-what-moved.md)

---

## What Lives in `modules/fusion/`

1. **[`fusion.brix`](fusion.brix)** -- Declarative static bounds, `verify-ich` cold-audit cadence (`1` in `16`), and the **declared cold-start POSIX `.sh` bridges**, one `cold_bridge` row each: [`spine_census.rye`](spine_census.rye) holds each row to a living tracked file and derives their count.
2. **[`fusion_dag.rye`](fusion_dag.rye)** -- Bounded dependency DAG (`max_nodes = 256`), cycle refusal, **CA-Nix comment-stripping semantic digests** (early cutoff when comments change while the code stays the same!), transitive SHA3-256 receipts, and MISS-side falsifiers.
3. **[`fusion_sow.rye`](fusion_sow.rye)** -- Incremental `git ls-files -s` per-blob public-seed engine backing [`../../publish-seed.rish`](../../publish-seed.rish). A closure HIT answers in about `0.17 s`, a delta of a few files in about `1.4 s`, and a cold projection in about `21 s`. The delta hands only the changed paths to the cold projector (`SOW_ONLY` in `sow_project.sh`), so each file earns the verdict a whole projection gives it, and the same `IDENT_CLEAN` and `NO_PERSONAL` walls the cold witness runs read the pen before anything reaches the cache. One engine runs at a time over one cache. [`../../tools/fusion/fusion_delta_equivalence_witness.rish`](../../tools/fusion/fusion_delta_equivalence_witness.rish) plants withheld files into a pen clone and compares the pen's cache with a cold projection, reproving only when the rules, the engine, or the control moves.
4. **[`link_census.rye`](link_census.rye)** -- Counts the broken relative
   links of the living pages by room (`census`, `list`), holds each room to
   the ceiling that [`link_census.kyri`](link_census.kyri) records (`check`),
   prints each room beside its first reading (`report`), and records a gain
   (`emit`). The walk leaves out the cold archive, dated pages, planted
   fixtures (`**Status:** Fixture`), and lowered pages (a page beside its
   `.husk` template is read through the template). A room that gains links
   reads `LinksRotted`; a room that loses links reads `LinksMended` until
   `emit` records the gain, so each count only falls. The witness
   [`link_census_witness.rish`](../../tools/fusion/link_census_witness.rish)
   plants each drift in a pen and reads each refusal by name.
5. **[`build_census.rye`](build_census.rye)** -- Names the files that fail to
   build and holds them to the ceiling of
   [`build_census.kyri`](build_census.kyri), one row for each failure
   (`fail KIND PATH`). A candidate is a real `.rye` file with a `pub fn main`
   line, built as it stands; a library is a real `.rye` file that lacks one,
   built through a root that `libroot` generates in a pen of links (the root
   references each public declaration, and a library that reaches up with
   `../` builds from a pen of its parent folder). `list` writes the
   candidates, `targets` writes `PATH TAB main|lib` for each buildable file,
   `partition` splits them for parallel workers (each room whole to one
   worker), `affected` finds the targets that a change can reach (a closure
   over the `@import` edges, by file name), `rows` writes the first rows of
   the table as targets, `classify` reads every error line of a build log
   and keeps the most basic of eleven kinds (api, import, link, name, splat,
   syntax, target, timeout, type, unreachable, other), `check` reads result
   rows against the table, `emit` records a gain, and `report` counts the
   rows by kind and room. A new failure reads `BuildRotted`, a recorded
   failure that builds reads `BuildMended` until `emit` records it, and a
   recorded path that left the tree reads `FileGone`. The runner
   [`build_census_run.rish`](../../tools/fusion/build_census_run.rish) builds
   every target in six workers (about 25 minutes, a daily posture), and the
   witness
   [`build_census_witness.rish`](../../tools/fusion/build_census_witness.rish)
   rebuilds eight recorded failures and the targets that a movement's changes
   reach, proves a library root and the parent pen on planted libraries, and
   plants each drift in a pen. The page
   [`reading-the-build-census.md`](../../docs-geode/operations/reading-the-build-census.md)
   walks each kind to its repair.
6. **[`slug_census.rye`](slug_census.rye)** -- Logs every living hit of a
   retired slug and holds the log to a ledger of one row for each file, in
   [`slug_census.kyri`](slug_census.kyri). The table holds the forms (a
   literal, a literal in any case, or a whole word, each with optional context
   words that the line must also hold), the path rules (a skipped tree, the
   elder room, the instrument files, and the stamped names that keep every
   word), the reason codes, the lanes, and the rows (`file FATE LINES REASON
   PATH`, with long paths continued on `+` rows). `scan` writes the log of
   every hit line, `check` reads the ledger against the tree, `report` prints
   each lane and fate, and `emit` records a gain (the first `emit` seeds the
   rows). A hit in a file that lacks a row reads `SlugUnlogged`, a file with
   more hit lines than recorded reads `SlugRotted`, one with fewer reads
   `SlugMended` until `emit` records the gain, and a row for a missing file
   reads `SlugGhost`, so each count only falls. The reader scans a file in one
   pass with a table of first bytes, and its selftest holds it to a naive
   reader that tries each form against each line. The witness
   [`slug_census_witness.rish`](../../tools/fusion/slug_census_witness.rish)
   holds the live ledger to the tree and plants 15 drifts in a pen. The page
   [`reading-the-slug-census.md`](../../docs-geode/operations/reading-the-slug-census.md)
   walks each row and refusal. One reader serves a second table,
   [`garden_census.kyri`](garden_census.kyri), which counts the old word for a
   garden: its `exempt lit TEXT` rows clear the lines that declare a garden to
   be Zig's allocator, and its witness
   [`garden_census_witness.rish`](../../tools/fusion/garden_census_witness.rish)
   plants 17 drifts. The wall of the
   [inherited-names spec](../../context/specs/inherited-names.md) stands beside
   them: the witness
   [`chapter_allocator_witness.rish`](../../tools/fusion/chapter_allocator_witness.rish)
   reads every tracked Rye source for the inherited allocator type and for
   its rename, and holds both counts at 0. The program `slug_census.rye`
   takes its allocator from `main`, as the other programs do.
   Two more tables share the reader:
   [`languages_census.kyri`](languages_census.kyri) holds the elder count and
   the elder lists of the language spine at zero open rows, and
   [`sprig_census.kyri`](sprig_census.kyri) holds a row for each living file
   that uses the word that the lexicon retired when it named *sprig* for the
   words of a name (304 hit lines in 43 files at its first reading on
   `20261203`). That table
   spells the word on zero lines of its own and holds itself and its bion at
   zero, and its witness
   [`sprig_census_witness.rish`](../../tools/fusion/sprig_census_witness.rish)
   holds the ledger, the walls, and the dated records, and plants three
   drifts in a pen.
7. **[`withhold_rows.rye`](withhold_rows.rye)** -- Reads every `sub_exclude`
   row of the seed manifest against the tree (`check`) and against a
   projected seed (`seed`). A row is a path string, so when a withheld folder
   moves, the row withholds zero files while both seed walls stay green; this
   program turns that move RED in the lap, ahead of any publish. A row whose
   path the tree lacks is at rest, and the manifest says why with a `rest`
   row that the program verifies: `left` (the path stays absent), `moved`
   with a `to` row (the new home stands and is itself withheld, by a row of
   its own or by a `personal` root that holds zero `allow` rows), `submodule`
   (`.gitmodules` declares the path), and `spaced` (the projector reads the
   row short at its first space, so the `seed` reading guards the file by its
   whole name). A path that is a link, or that passes through one, reads as a
   link, since its content lives elsewhere. Each refusal carries a name and
   the path at fault (`RowAdrift`, `RowNamesLink`, `MovedToOpen`,
   `RestRowAwake`, `RowShipped`, and eleven more). The witness
   [`withhold_rows_witness.rish`](../../tools/fusion/withhold_rows_witness.rish)
   reads the living manifest against the living tree and the living seed
   cache, then plants 15 faults in a pen tree, a pen seed, and a copy of the
   living manifest. One limit stays open for a later card: a single file that
   leaves a withheld folder while the folder stays.
8. **Operator-private terms** -- A pier keeps some names out of every seed: a
   person, a counterparty, a matter. Such a name rests in zero tracked files.
   It stands as a `seed_withhold_term <expression>` row of the gitignored
   publish config (its template documents the key), and three programs read
   the rows at run time. The projector `sow_project.sh` withholds whole any
   page whose own bytes match a row, binary bytes included, ahead of the
   scrub, so a scrub rule that rewrites one word of a name leaves the page at
   home. The leak wall `sow_leak_scan.sh` reads the rows in every file, and
   the rows and the identity list in every folder name, file name, and link
   target of a seed, naming each hit by its kind (a link by its own path).
   The engine `fusion_sow.rye` hashes the config into its rules key, so a row
   that arrives or leaves sends the next run down the cold road. Both scripts
   stop with status two on a broken row, or on a row
   that meets the empty line. The witness
   [`seed_withhold_terms_witness.rish`](../../tools/fusion/seed_withhold_terms_witness.rish)
   proves the road in a pen with a made-up name: a clean page ships byte for
   byte, each page that holds the name stays home, both walls read clean, and
   each planted fault reads by name. Two limits, named: a name broken across
   two lines is met by a row for its last word alone, and a compressed paper
   hides its text, so a room withheld by path is its guard.
9. **[`witness_census.rye`](witness_census.rye)** -- Counts, for each room of
   `modules/`, `languages/`, and `terrarium/`, the programs (a real Rye file
   with a line that opens `pub fn main(`) and the programs that a bion names,
   and holds the rest, the unrun programs, to the ceiling of
   [`witness_census.kyri`](witness_census.kyri). A bion names a program when
   the program's path stands in a `source` row of the registry, in the elder
   script, in the script of a Rishi bion, or in a script that one of those
   names in turn. A room with more unrun programs than its ceiling reads
   `WitnessRotted`; a room with fewer reads `WitnessMended` until `emit`
   records the gain, and `emit` refuses to raise a ceiling, so each count only
   falls and a new program is born with a bion. `RowStale`, `RoomUnrecorded`,
   `RoomGhost`, and `BadTable` name the other drifts; `list` prints each unrun
   program, and `report` prints each room beside its first reading. The first
   reading, at commit 695: 1,528 programs in 31 rooms, 216 named by a bion, and
   1,311 unrun. The reading is a lower bound of what runs, since a script that
   builds a path from parts names it out of sight. The witness
   [`witness_census_witness.rish`](../../tools/fusion/witness_census_witness.rish)
   holds the living tree to the table and plants nine drifts in a pen.
10. **[`kyri_brix_census.rye`](kyri_brix_census.rye)** -- Counts, for each
    room and each class, the tracked Kyri and Brix files, the files that hold
    a line past column 80, and the files that hold a byte past ASCII, and
    holds both counts to the ceilings of
    [`kyri_brix_census.kyri`](kyri_brix_census.kyri). It reads each file with
    the two checks of [`gate_runner.rye`](gate_runner.rye), so the census and
    the gate table hold one meaning of each rule. A room is the first two
    folders of a path; a class says how free the bytes are: `dated` (a
    stamped basename, testimony), `fixture` (a folder named `fixtures`, where
    a witness may pin the bytes), and `living` (free to mend today). A row
    above a ceiling reads `ColumnsRotted` or `AsciiRotted`; a row below one
    reads `ColumnsMended` or `AsciiMended` until `emit` records the gain, and
    `emit` refuses to raise a ceiling, so each count only falls and a new
    table is held from the day it lands. `RowStale`, `RoomUnrecorded`,
    `RoomGhost`, and `BadTable` name the other drifts; `list` prints each
    file past a rule, and `report` prints each row beside its first reading.
    The first reading, at commit 700: 189 files in 33 rows, 78 with a line
    past column 80 (63 Kyri and 15 Brix) and 93 with a byte past ASCII (70
    and 23); 31 and 27 of those are living files. The witness
    [`kyri_brix_census_witness.rish`](../../tools/fusion/kyri_brix_census_witness.rish)
    holds the living tree to the table and plants eleven drifts in a pen.
11. **[`spine_census.rye`](spine_census.rye)** -- Reads the tracked files for
    the two languages that the spine rule sends away. A Python or JavaScript
    file (by its suffix, or by the shebang of a file with a dotless name) may
    stand only in a glass room or under a fixture row of
    [`spine_census.kyri`](spine_census.kyri): today that is the WASM preview
    worker in `terrarium/` and one planted fixture. A shell script that holds
    a Python here-doc, or that runs inline JavaScript, must stand in a list of
    the same table, and each list only shrinks: a new file or script reads
    `SpineRotted`, `HereDocRotted`, or `InlineRotted`; a row whose file or
    script mended reads `SpineMended`, `HereDocMended`, or `InlineMended`
    until `emit` drops it; and `emit` refuses to add a row. `census` prints
    what stands now as rows. The rule's second clause is read in the same
    `check`: the `bridges` row of the table names
    [`fusion.brix`](fusion.brix), and each of its `cold_bridge` rows must
    name a living tracked file, which only a line of `git ls-files -s`
    vouches for, since it says the mode. A row whose path zero living
    tracked files hold (a file that left, a link, a submodule, a file of
    the cold archive, or a path that the list names only on a plain line)
    reads `BridgeAbsent`, a second row for one path `BridgeTwice`, a row
    of another shape `BadBridgeRow`, and a table of zero well-formed rows
    `BridgesEmpty`; the GREEN line derives the count of the declared
    bridges from the rows. A path that git quotes reads as the name it
    stands for. A list of zero paths that the reading reads (zero lines,
    or only links, submodules, and cold files) reads `ListEmpty` and ends
    every verb. The first reading, at commit 701: 6,062 files and
    1,157 shell scripts read, 2 files of the two languages, 16 scripts with
    a Python here-doc, and 1 with inline JavaScript (the SSH hook, a
    declared bridge). The witness
    [`spine_census_witness.rish`](../../tools/fusion/spine_census_witness.rish)
    holds the living tree to the table, reads the rule texts for a typed
    total of the bridges, and makes twenty plants in a pen.
12. **[`ring_census.rye`](ring_census.rye)** -- Reads the rooms, their
    rings, and the tracked links between them. A Rye file imports only its
    own subtree, so a room reaches a sibling room through a link, and a link
    that climbs makes a lower room lean on a higher one. The table
    [`ring_census.kyri`](ring_census.kyri) seats each room by the ring table
    of [`modules/README.md`](../README.md) (`seat ROOM RANK`: the spine
    beneath ring 0, a ring from 0 to 4, or `open`), and holds for each pair
    of rooms the count of links that climb (`up`) and the count that hang
    loose while a seat is open (`loose`), each as a ceiling that only falls.
    A pair over its ceiling reads `EdgeRotted` (a new pair stands under
    zero), a pair under it reads `EdgeMended` until `emit` records the fall,
    and `RoomUnseated`, `SeatGhost`, and `BadTable` name the other drifts.
    Each link is read one hop, where its own text points. An `ask` row is a
    seat that waits for the steward's word, and the verb `ask` prints what
    each one would move. The first reading, at commit 705: 33 rooms, 300
    links of the rooms, 101 that climb in 13 pairs and 9 that hang loose in
    6; twelve asked seats in five questions
    ([the seat question](../../active-development/date/20261203/20261203-053435-est_the-seat-question-five-rooms-for-your-word.md)).
    The witness
    [`ring_census_witness.rish`](../../tools/fusion/ring_census_witness.rish)
    holds the living tree to the table and plants eleven drifts in a pen.
13. **[`fail_word_census.rye`](fail_word_census.rye)** -- Reads the stage
    sources of `terrarium/src/` for the fail word. A source holds the word
    when one of its lines, outside comments and strings, stores
    `0x0001_3333` through the test finisher (by pointer, by index, or
    through a local pointer declared from it), as a number or as a
    constant of the source; a store of the bare low half `0x3333` ends
    QEMU at status 0, so it stands in zero sources. The table
    [`fail_word_census.kyri`](fail_word_census.kyri) holds one row for each
    source (`holds` or `lacks`) and a ceiling on the count that lacks the
    word, which only falls. A bare store reads `BareLowHalf`, a holds row
    whose source lost the word reads `WordLost`, a lacks row whose source
    gained it reads `WordGained` until `emit` records the gain, and
    `StageUnlisted`, `RowGone`, `CeilingRose`, and `BadTable` name the
    other drifts; `emit` refuses a bare store, a lost word, a new source
    that lacks the word, and a rise. The census reads form, and its bion
    wakes behavior. The first reading, at commit 715: 44 sources, 15 held
    the word, 3 stored the bare half, and 26 lacked it; the three bare
    halves were mended in the same commit. The witness
    [`terrarium_fail_word_witness.rish`](../../tools/terrarium/terrarium_fail_word_witness.rish)
    wakes `tally_garden` at both widths, ends a copy with a false
    assertion at status 1, holds the living room to the table, and makes
    ten plants in a room of its own.

## Living Witnesses (Registry Bions)

Verified against `tools/witness/registry.kyri` on every lap:

- `bion lap_disk_floor` -- checks free disk space ahead of every lap (`3,072 MiB` floor).
- `bion gate_table` -- enforces `modules/fusion/gates.kyri` including `16` walled 80-column rooms (`room_max_cols 80`).
- `bion ring_census` -- holds ring seats and climbing-link ceilings (`modules/fusion/ring_census.kyri`).
- `bion witness_census` -- holds per-room unrun program ceilings (`modules/fusion/witness_census.kyri`).
- `bion link_census` -- holds relative link ceilings across living rooms (`modules/fusion/link_census.kyri`).
- `bion kyri_brix_census` -- holds Kyri and Brix 80-column and 7-bit ASCII ceilings.
- `bion garden_census` -- holds the garden terminology wall at zero open rows.
- `bion rye_build_assertions` -- proves default bion builds keep `std.debug.assert` active.
- `bion rfc_hammock` -- holds the four Hammock headings in pulp RFCs.
- `bion rishi_choir` -- runs the 32 live Rishi tests and accounts for all 38 scripts in `languages/rishi/tests/`.
- `bion ring_doors_hub` -- proves every bion named in Ring 0 and Ring 1 doors stands in `tools/witness/registry.kyri`.
- `bion ryekey_control` -- proves `languages/rye/bin/rye` `.ryekey` build receipts from both sides (44-leg `ryekey_control.sh` + live hit/miss/stale-receipt heal).
- `bion shell_census` -- holds every living tracked POSIX shell script to `modules/fusion/shell_census.kyri` and the declared bridges and lap seams of `modules/fusion/fusion.brix` (`ShellRotted`, `SeamAbsent`, `FixtureRotted`, `ShellMended`, and falling ceilings).
- `bion lap_groups` -- partitions all registered bions into `serial` (including all `6` fixed-port Blaze delivery bions and shared-state bions) and `4` disjoint parallel lanes (`modules/fusion/lap_groups.kyri`), proving identical serial vs. grouped verdicts including a planted failing step.
- `bion spindle_census` -- enforces the Capricorn 790 Molt Breach (`hub -> bion`), proving zero legacy `hub ` registry rows, closing counts, or door bullets and holding remaining living prose lines beneath a falling ceiling (`modules/fusion/spindle_census.kyri`).
- `bion red_census` -- enforces the Aquarius 806 Molt Breach (`red` / `reds` vocabulary wall), holding every living non-dated tracked file at zero occurrences of the retired three-letter insect defect word and all prefixed derivatives while keeping `std.debug.assert`, `debug`, `debugger`, and `debugging` welcome (`modules/fusion/red_census.kyri`).
- `bion code_ascii_census` -- measures bytes past 7-bit ASCII per room across tracked `.rye`, `.glow`, and `.rish` files (`72` rooms, explicit `fate` rows for intentional fixtures, falling room ceilings in `modules/fusion/code_ascii_census.kyri`, refusing `PastBytesExceeded`, `CeilingRose`, `UnknownRoom`, and `BadTable` by name).
- `bion reds_rung` -- derives and verifies the 0-indexed strictly ascending rung view (`0..46` over `construction/REDS.md`) via `modules/fusion/reds_rung.rye` (refusing planted `DuplicateStamp`, `OutOfOrderStamp`, and `BadRung` by name) and joins `reds_spine_derive_scan.sh` and `unshared_citation_scan.sh` in one registered bion.
- `bion rung_census` -- enforces the Gemini 858 Molt Breach (`rung` / `rungs` vocabulary wall), holding every living non-dated tracked file at zero occurrences of the retired seven-letter position word (colliding with the Bitcoin inscription program Grain declines to support) and its plural/compound forms while keeping `rung`, `rungs`, `cardinal`, `ordinary`, and `coordinate` welcome (`modules/fusion/rung_census.kyri`).
- `bion orphan_meter_census` -- measures every tracked `.sh` script under `tools/fixtures/` (`1,111` scripts: `261` live, `850` orphans split into `787` yonder-only and `63` zero-caller) via `modules/fusion/orphan_meter_census.rye`, holding `orphans` and `zero` beneath falling ceilings (`modules/fusion/orphan_meter_census.kyri`, refusing `OrphansRose`, `ZeroCallersRose`, `CeilingRose`, and `BadTable` by name).
- `bion root_walk_census` -- counts tracked `.sh` and `.rish` scripts under `tools/` testing the stale pre-`languages/` `rishi/bin` root (`1,317` scanned, `176 -> 168` stale after repairing all `8` live-called scripts onto `languages/rishi/bin`) via `modules/fusion/root_walk_census.rye`, proving `wasmtime_preflight.sh` and `sha3.sh` resolve the repo root cleanly from `/tmp` and holding `stale` beneath a falling ceiling (`modules/fusion/root_walk_census.kyri`, refusing `StaleRootWalksRose`, `CeilingRose`, and `BadTable` by name).
