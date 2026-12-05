# Reading the Build Census -- which modules build today and what a row asks

**Language:** EN
**Stamp:** `20261201.104112` (EST)
**Voice:** Kyri
**Style:** Teacher warmth over Gauge numbers, Radiant (`0.0%` prose negation,
verified by `grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the commands, the counts, and the repairs
below are checkable today; the macOS reading and a target-aware reading are
vision)
**Source:** `modules/fusion/build_census.rye` and its table, read on
`20261201` after the first full reading of the tree.

---

## What the Census Reads

A **candidate** is a real `.rye` file with a `pub fn main` line, and a
**library** is a real `.rye` file that lacks one (a symlink is a second name for
the same file, so the walk reads the real file once). The census builds each
candidate as it stands with `tools/fixtures/r/rye_build.sh`, and it builds each
library through a **root** that it generates: a pen of links to the folder of
the library, below `tools/.build/census_lib`, and one file that imports the
library and references each public declaration, so that each function is
analyzed as well as parsed. A plain import skips a function that stands unused,
and the root reads that function too. A library that reaches up with `../` builds from
a pen of its parent folder instead. The walk leaves out `yonder/`, the elder
room `active-designing/` (dated testimony), and any folder that ends in
`_corpus` (fixture inputs that a rung assembles). On `20261201` the tree held
1,594 candidates and 284 libraries.

Two readings stand on record. The first reading of the candidates, at commit
`79841d35`, found **107 of 1,594** unbuilt, because a spindle builds only the few
modules that it names and drift from the compiler went unseen. The first
reading of the libraries found **104 of 284**, and 100 of those are sources
that only another target builds. The ceiling in
[`build_census.kyri`](../../modules/fusion/build_census.kyri) holds **135**
rows now, and a ceiling only falls.

## Run It

```
nix-shell -p file --run \
  'languages/rishi/bin/rishi run tools/fusion/build_census_run.rish'
tools/.build/build_census report modules/fusion/build_census.kyri
```

The runner builds every candidate and every library in six workers (each room
goes whole to one worker, so each shadow name has one builder) and takes about
25 minutes, so it suits a daily posture. `witness_all` holds a lighter spindle,
[`build_census_witness.rish`](../../tools/fusion/build_census_witness.rish): it
rebuilds eight recorded failures, rebuilds the targets that the day's changes
reach (a closure over the `@import` edges, by file name), proves a library root
on a planted library, and plants each drift in a pen to read it by name. A
change that reaches more than 160 targets leans on a fresh run of the full
census, and the spindle reads `stale` once more than 80 `.rye` files have changed
since the table last changed.

## Read a Row

A row reads `fail KIND PATH`, and the kind names the first refusal in the log
of the build (`build_census classify` holds the rules, proven on embedded text).
Every error line of the log is read, and the most basic kind wins (target,
link, api, import, name, splat, type, syntax, unreachable, other), so the order
in which the compiler prints its errors leaves each row where it stands. Each kind below
pairs with the repair that cleared it on `20261201`.

| Kind | The compiler said | What it asks | Cleared on `20261201` |
|---|---|---|---|
| api | `no field named 'decls' in struct` | The type info lists names in parallel arrays (`decl_names`, `field_names`, `field_types`) | 53 files read `.decls`, 8 read `.fields`; each loop reads the new names |
| type | `expected error union type, found '[32]u8'` | A call stopped returning an error, so drop the `try` | three crypto modules |
| type | `type '@EnumLiteral()' not a function` | A literal needs its type first: `const lim: std.Io.Limit = .limited(n)` | `brush_parse.rye`, seven sites |
| type | `operator == not allowed for type` (an error union) | The call returns `!u32`, so add `try` | `line_raycast.rye`, five sites |
| splat | an untyped `@splat(0)` | Name the array: `@as([32]u8, @splat(0))` or a typed constant | two scalar modules of crypto, eight sites |
| name | `use of undeclared identifier` | A name set in one branch and read in the other; hoist it above the `if` | `filter_strip_tap.rye` |
| import | `no module named 'x.rye' available within module 'y'` | An `@import(` call wrapped across lines; the transpiler reads a `.rye` import only when its string follows on the same line | three files, four dependents |
| import | `could not read 'dir/x.rye': FileNotFound` | The sibling link is missing; add the symlink that the other rooms carry | two `tally_str_repeat.rye` links |
| import | `import of file outside module path` | A `.zig` import leaves the module root; the wiring wants a decision | two modules stay on the table |
| link | `undefined symbol: objc_getClass` | Host-bound code (macOS and iOS shells); it links on that host | eighteen files stay on the table |
| target | `invalid mnemonic: 'ecall'` | Assembly or an entry symbol that only another architecture builds; the owning spindle builds it at its own triple, and this host lacks the means to mend it | 102 files stay on the table (the Comlink guests, the terrarium shells, the Aurora stages) |
| syntax | `expected ';' after statement` | A parse refusal; read the line of the log | zero rows today |
| unreachable | `reached unreachable code` | A comptime assertion fired inside a library | zero rows today |
| timeout | exit code 124 | The build ran past 240 seconds | zero rows today |

The wrapped import hid in plain sight: the 80-column rewrap had split three
calls over several lines. The rewrap tool now keeps an import call whole, and
a break after the equals sign is the one break that stays.

## What the Ceiling Does

`build_census check TABLE RESULTS` reads three refusals by name:

- `BuildRotted` -- a target fails and the table lacks its row.
- `BuildMended` -- a recorded failure builds, and the table waits for `emit`.
- `FileGone` -- a recorded path left the tree.

After a repair, run the census and then `build_census emit`: the row leaves
the table, the `first-reading` lines keep their 107 of 1,594 and 104 of 284, and the next
check reads GREEN at the lower ceiling.

## What the Census Leaves Out

Three blind spots stand named, each one a card on the board:

- **One host.** Every reading came from Linux. The eighteen `link` rows are
  macOS and iOS shells that a macOS host would read differently, and the 102
  `target` rows wait for a reading that builds each source with its own
  triple.
- **Runtime.** A build proves that the module compiles. Each module's own
  `selftest` (run from its home folder) proves that it behaves, and the spindles
  that name a module carry that proof.
- **Deep private code.** A root references the public declarations of a
  library, so a private function that stays out of reach of every public one
  stays unread.

## Rooms

`Room: checkable` -- the candidate and library rules, the eleven kinds, the
three refusals, the roots, the table, and each repair above stand under
`build_census_witness.rish`. `Room: vision` -- the macOS reading, the
target-aware reading, and a census that runs on a schedule by itself.

## Kin

- [`../../modules/fusion/README.md`](../../modules/fusion/README.md) -- the
  program, its commands, and its neighbors.
- [`../../context/STANDFAST.md`](../../context/STANDFAST.md) -- the ratchets by
  measurement (broken links and failing builds).
- [`build_census_run.rish`](../../tools/fusion/build_census_run.rish) -- the
  daily runner.

*May every module that builds be counted, and every one that stops be named
the day it stops.*
