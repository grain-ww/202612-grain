# Blaze -- the Referential Namespace

**Language:** EN
**Last updated:** 2026-12-02
**Status:** Checkable -- referential namespace front door
**Where this sits:** home is [`../README.md`](../README.md) - a first hour in your hands is
[`../docs-geode/tutorials/the-first-hour.md`](../../docs-geode/tutorials/the-first-hour.md) - the whole
path from nothing to a signed, sandboxed home is [`../SOURCE.md`](../../SOURCE.md)
**Style:** Gauge, Door setting (see `../context/GAUGE_STYLE.md`)

---

Blaze is where names live. A name is **peer / bolt / revision / path**, and **recall** of a name returns the same bytes for all time -- referential transparency held as a law, verified by digest on every read. Content is a **resin** at a SHA3-256 address; history accretes and never rewrites; a **Tile** marks each leaf's layout. The full why rests in the namespace brief at [`../active-designing/date/202607/20260706-023912_the-referential-namespace.md`](../../active-designing/date/202607/20260706-023912_the-referential-namespace.md); the normative surface rests in the reference spec at [`../context/specs/20260707-011412_blaze-referential-namespace-reference.md`](../../context/specs/20260707-011412_blaze-referential-namespace-reference.md).

The module grew as one foundation and a family of compositions. `recall_lap1.rye` holds the catalog and its laws; every file after it **imports that foundation and confines its edits to its own layer** -- a pattern that held across the entire arc, parity 159 through 185.

## The Family

| File | One line | Witness |
|------|----------|---------|
| `recall_lap1.rye` | The foundation: `BoltCatalog`, append-immutable revisions, digest-verified `recall`, in-process `syncRevision` | registry spindle `blaze_recall_lap1` (the three laps) |
| `recall_sync_wire.rye` | Sync request/response payload encoding for the wire | (exercised by every wire witness) |
| `recall_sync_delivery.rye` | One-shot per-resin sync over sealed datagrams, hosted **38478/38479** | `tools/m/blaze_recall_lap3_wire.rish` |
| `resin_batch.rye` | The signed batch frame (kind `0x03`): one signature, payloads prove by digest, have-already lane | `tools/m/blaze_resin_batch.rish` |
| `beading.rye` | A resin too large for one frame beads into content-addressed beads under a `bead-index` | `tools/m/blaze_beading.rish` |
| `recall_beaded.rye` | Append and recall transparent to size; beads land as derived `{path}.bN` leaves; `hydrate_bead_store_from_catalog` | `tools/m/blaze_recall_beaded.rish` |
| `recall_batch_wire.rye` | Batch response framing + chunking (kind `0x04`) and the bounded `BatchAssembler` | (via batch witness) |
| `recall_batch_delivery.rye` | Batch sync over the wire, hosted **38480/38481**, chunked and beaded crossings; one bound socket per assembly with a silent-peer timeout | `tools/m/blaze_recall_batch_wire.rish` |
| `recall_by_mark.rye` | Read by Tile within peer/bolt/revision; shared marks refuse without a path hint | `tools/m/blaze_recall_by_mark.rish` |
| `recall_two_way_sync.rye` (+`_delivery`, **38482/38483**) | Both directions as two symmetric `syncRevision` calls | `tools/m/blaze_recall_two_way_sync.rish` (+`_wire`) |
| `recall_catch_up.rye` (+`_delivery`, **38484/38485**) | Try the next unheld revision until one ask comes back empty | `tools/m/blaze_recall_catch_up.rish` (+`_wire`) |
| `recall_subscribe_poll.rye` (+`_delivery`, **38486/38487**) | Bounded repeat cycles over catch-up; host mirror is the same loop with a named pair list; `sleepIntervalNs` at cycle boundary | `tools/m/blaze_recall_subscribe_poll.rish` (+`_wire`, `_interval`, `_stop`) |
| `recall_tablecloth_query.rye` | Optional-field filter over the bounded catalog; every match returned in held order | `tools/m/blaze_recall_tablecloth_query.rish` |
| `snapshot_export.rye` | I2 snapshot export: batch replay - horizon bundles - hosted wire per revision group | `tools/m/blaze_snapshot_replay.rish`, `tools/m/blaze_snapshot_horizon.rish`, `tools/m/blaze_snapshot_wire.rish` |
| `snapshot_export_delivery.rye` | Snapshot export delivery: source-loop + fetcher over batch wire, hosted **38490/38491**; device **15567/15568** | `tools/m/blaze_snapshot_wire.rish` |
| `src/` | Blaze's own seed and the **Weave** aspect -- its own section below | see *The Weave* |

**Every delivery module's hosted pair is machine-wide, and this pier runs eight trees.** The seven
`*_delivery.rye` modules bind their two numbers at compile time, and two of them -- the snapshot
export and the Tablecloth query -- bind the same pair, 38490 / 38491. Each module reads
`SO_REUSEADDR` back and asserts it zero rather than setting it, so a second binder is refused with
`error.BindFailed` naming the bind site; a witness driving one of these binaries takes the pair
through [`../tools/fixtures/m/blaze_delivery_port_lock.sh`](../../tools/fixtures/m/blaze_delivery_port_lock.sh)
first, so two lawful runs never meet. Held by
[`../tools/m/blaze_udp_reuseaddr_witness.rish`](../../yonder/tools-waymark-era/m/blaze_udp_reuseaddr_witness.rish), and
the whole port table lives at [`../comlink/README.md`](../comlink/README.md).

Device-wire labs mirror the hosted ports under `../comlink/` -- `run_recall_sync_wire_lab.sh`, `run_recall_batch_wire_lab.sh`, `run_recall_catch_up_wire_lab.sh`, `run_snapshot_export_wire_lab.sh` (sync **15561/15562**, batch **15563/15564**, catch-up **15565/15566**, snapshot **15567/15568**).

## The Weave -- the aspect Blaze was named for

Beneath the namespace sits [`src/weave.rye`](src/weave.rye), and it answers the other half of the
module's own question. Where recall keeps faith with **bytes**, the weave keeps faith with a
**document**: it holds every line a file has ever held, so that two hands editing one page join by
construction rather than by luck.

Three rules carry the whole model. A line is **named** by a pair, position and site, and **placed**
by a triple, run then site then position. Its **generation count is the tombstone** -- odd means the
line stands, even means it has gone, and zero means this side has yet to meet the line. Zero is
itself even, so an unseen position reads as gone through the very same parity test. And a **position
is permanent once given**, so a merge unions rather than renumbers. One `apply` takes one run and as many positions as it
inserts, which is what makes three inserted lines sort as one block.

A Witness cell that names a registry spindle (a name that opens with `blaze_`) points
at a row of `tools/witness/registry.kyri`; `witness_all` builds and runs it in
every lap. The section The Witnesses Today lists them.

| Surface | What it answers | Witness |
|---|---|---|
| `Line` - `Diff` - `Weave` | the model itself: every tracked copy declares the same fields in the same order | `tools/m/blaze_weave_model_witness.rish` |
| `apply` - `current` | an edit lands, and the document reads back in document order | `blaze_weave_apply` - `blaze_diff` |
| `merge` | two weaves join: one answer in all six orders, associative, idempotent, both refusals by name | `blaze_weave_merge` |
| `annotate` | what each side did at every position, in one of five readings -- `left_only`, `right_only`, `agreed`, `left_moved`, `right_moved` | `blaze_weave_annotate` |
| `from_v1` - `to_v1` | the elder `blaze-weave-v1` record lifts in and writes back, every byte on disk reading the same document after | `blaze_weave_v1_lift` - `blaze_weave_v1_write` |
| `to_v2` - `from_v2` | the widened record carries the pair and the triple whole | `blaze_weave_v2` |
| `blaze annotate <file>` | the same reading, reaching a person: every line marked two spaces, `+` or `-`, and the store left exactly as it stood | `tools/m/blaze_annotate_cli_witness.rish` |

The CLI carries that last row across. `blaze status` answers how many lines moved; `blaze
annotate <file>` answers what each line DID, reading the stored weave against the working file's
text and marking every line from the same two generation counts the merge reads. It is a reading, so
it writes nothing: the store keeps its bytes, HEAD keeps its place, and a second run prints the same
answer. A command that only reads opens through `open_for_reading`, which asks the directory whether
a repository stands here rather than asking the function that would answer by making one (the red
of `20260911.053330`).

Beside the weave, `src/` holds Blaze's own seed: `main.rye` writes the elder record on every
commit (`tools/m/blaze_cli_record_witness.rish`) and `store.rye` holds it
(registry spindle `blaze_store`). One guard stands over the whole room rather than over any
one surface -- registry spindle `blaze_declaration_walk` takes the address of every public
declaration, and that address is what forces analysis. Zig analyses lazily, so a plain build proves
one thing: the module parses. A module whose declarations stay untouched therefore keeps its green
the day a toolchain moves past it, and every `grep` reading it agrees (REDS %449).

The seed program names two bounds and meets each by name. A working file read by
`add`, `status`, or `annotate` may hold 4 MiB (`max_working_file_bytes`), and the
`.brix` descriptor read by `init`, `brix`, or `add` may hold 64 KiB
(`max_descriptor_bytes`, room for the 1,024 rows that one commit may name).
`Dir.readFile` fills the buffer it is handed and stops, so until commit 681 a
longer file came back as its first bytes while the read still reported success:
a file of 6,000,012 bytes wove as its first 4 MiB and `status` read it clean, and
the descriptor of this repository (339 file rows) read as its first 150. Each
buffer now holds one byte more than its bound, so a read that passes the bound
is refused `FileTooLarge` or `DescriptorTooLarge` with exit code 1 and the store
left as it stood (registry spindle `blaze_bound`).

The seed program runs under the verb group `grain-ww blaze <verb>`, in the manner
of `grain-ww brix`: `init`, `add [FILE]`, `log`, `status FILE`, `annotate FILE`,
`version`, and `brix`, with `help` listing each verb in one sentence. The group
runs `tools/.build/blaze` from the repository root (build it with `sh
tools/fixtures/r/rye_build.sh modules/blaze/src/main.rye
-femit-bin=tools/.build/blaze`), keeps the store in `.blaze/` of the current
directory, and passes the text and the exit code of the program through. An
unknown verb is named with exit code 2, and a root that lacks the program is told
how to build it with exit code 1 (registry spindle `blaze_group`).

The mantra is the default movement of the house, written once as a verse of nine
beats (Place, Prove, Choose, Weave, Build, Join, Record, Thank, Offer) in
`modules/blaze/src/mantra.rye`. The aspect is pure: it holds the beats as plain
values and refuses a verse that lacks a beat, holds one twice, or keeps the
words in another order (`BeatMissing`, `BeatRepeated`, `BeatOutOfOrder`, and
`TooManyBeats`). `grain-ww blaze mantra say` prints the verse as a table of two
lines for each beat (what it reads, then its system, its room, and the edge it
acts through), a lesson, a closing line, and a line of thanks last. A beat whose
edge has yet to land reads `vision` (today `Join` and `Thank`), and the card
that lands the edge flips the room in the verse. The verse program stands at
`tools/.build/blaze_mantra` (registry rows `blaze_mantra` and
`blaze_mantra_verse`).

`grain-ww blaze mantra plan` turns what a movement reads into the nine steps of the
verse, and `grain-ww blaze mantra check` refuses by name when the clean path
stands open. The reading is a plain value (the wheel, the last full run, the
front card of the board, the tracked files, the changed files, the regions, and
the line of thanks), the functions are pure, and the thin edge reads the files
that the options name: `--board FILE` (default: the board that `grain-ww husk`
reads), `--run FILE` (the log of the last full run; default
`tools/.build/witness_all.log`), `--brix FILE` (default `.brix`), `--changed FILE`,
`--regions FILE`, `--listed FILE`, `--wheel TEXT`, `--thanks TEXT`, and the
switch `--strict`. The refusals come in the order of the verse: `RunUnread` and
`RedsStand` (Prove), `NoFrontCard` (Choose), `UntrackedChange` (Weave: a changed
file outside the file rows of `.brix`), `RegionUnread` (Join, in the strict
setting only, so the record goes on by default), and `ThanksMissing` (Thank). A
log that holds the closing line of `witness_all` reads GREEN, any other log reads
RED, and an absent or empty log reads unread. The front card is the last
unchecked line of the board, the same card that `grain-ww brix stack` reads
(registry spindle `blaze_mantra_plan` holds the pair). The tracked set is the file
rows of `.brix` today, so a movement that changes a page outside that list reads
`UntrackedChange`; the card that composes the whole movement decides which files
count.

Every Rye witness lives beside the module it proves, under `src/`, because Zig holds an import
inside the root file's own directory -- a test one room away would have to copy the module, and a
copy proves the copy. The charter is
[`../active-designing/date/202609/20260905-153729_blaze-was-named-for-the-weave.md`](../../active-designing/date/202609/20260905-153729_blaze-was-named-for-the-weave.md).

## The Witnesses Today

The registry holds 53 Blaze rows (spindle names that open with `blaze_`;
`grep -c '^spindle blaze_' tools/witness/registry.kyri` counts them), and
`tools/witness_all.rish` builds and runs each from the repository root in every
lap, so the reds-first law guards the versioning system as it guards the rest
of the house:

- 23 rows build one witness program and run it (15 from `src/` and 8 beside the
  modules): the weave (`blaze_weave_merge`, `blaze_weave_apply`,
  `blaze_weave_annotate`, `blaze_weave_order_record`, `blaze_weave_v1_lift`,
  `blaze_weave_v1_write`, `blaze_weave_v2`, `blaze_weave_tablecloth`, and
  `blaze_weave_tablecloth_seam`), `blaze_diff`, `blaze_declaration_walk`, the
  receipts and consent (`blaze_consent_replay`, `blaze_receipt_offer`,
  `blaze_receipt_offer_snapshot`, `blaze_receipt_refusal_chain`, and
  `blaze_receipt_refusal`), and the bolts (`blaze_bolt_apply_step`,
  `blaze_content_bolt`, `blaze_curriculum_bolt`, `blaze_ecology_guides_bolt`,
  `blaze_hardware_bolt`, `blaze_integration_bolt`, and `blaze_remaining_bolt`).
- 23 rows run the `selftest` of a module: the foundation (`blaze_recall_lap1`
  runs its three laps), the beads and the spool (`blaze_beading`,
  `blaze_beading_dedup_ratio`, `blaze_spool`, `blaze_spool_dedup_ratio`,
  `blaze_resin_batch`, `blaze_beaded`), reads by mark and by query
  (`blaze_by_mark`, `blaze_tablecloth_query`, `blaze_tablecloth_hit_census`),
  the sync family (`blaze_two_way_sync`, `blaze_catch_up`,
  `blaze_subscribe_poll`) with its delivery pairs (`blaze_sync_delivery`,
  `blaze_batch_delivery`, `blaze_two_way_sync_delivery`,
  `blaze_catch_up_delivery`, `blaze_subscribe_poll_delivery`), the snapshot
  export (`blaze_snapshot_export`, `blaze_snapshot_export_delivery`,
  `blaze_snapshot_projection`), the bridge `blaze_vantage`, and the verse `blaze_mantra`. A delivery row
  binds localhost UDP ports for a moment (the pairs 38478 to 38491), and a
  host that holds one of them reads RED with `BindFailed`.
- `blaze_store` hands `store_witness` an empty pen, reads the two refusals of its
  door (a call that leaves the pen unnamed, and a pen that is absent), and
  removes the pen.
- `blaze_merge_fault` plants a merge that drops a line in a pen copy of
  `weave.rye` and reads the merge witness go RED by name (`prove_six_orders`),
  with the untouched copy GREEN beside it; `blaze_resolve_fault` plants the next
  slot of a held path answered as a gap in a pen copy of the foundation, and
  reads the foundation selftest go RED in `run_lap2_selftest` and the bolt
  witness in `claim_crash_and_refusals`.
- `blaze_bound` builds the seed program and meets its two bounds by name in
  pens (a file of exactly 4 MiB and a descriptor past the old 8,192 bytes read
  whole, a file or descriptor past its bound is refused), reads the descriptor
  of this repository whole, and plants the removal of each refusal in a pen
  copy to read the old prefix come back.
- `blaze_group` builds the command line and the program, runs the verbs of
  `grain-ww blaze` in a pen that stands as a small repository root (a file woven
  twice, a status after an edit, an annotate, a log of two commits, the
  descriptor), reads the refusals by name (an unknown verb, a verb that needs a
  file, `FileTooLarge`, `DescriptorTooLarge`, and a root that lacks the program),
  and plants a verb list that drops `annotate` in a pen copy of the command line.
- `blaze_mantra_verse` says the verse through the group and reads the printed
  text (the nine beats in order, 80 columns, 7-bit ASCII, two rooms of vision,
  the thanks last, 0.0 percent negation by the house checker), reads the
  refusals of the group, and plants three faults in pen copies of the source (a
  dropped beat, a removed refusal, a moved bound) that each read RED by name.
- `blaze_mantra_plan` reads the thin edge of `plan` and `check` in pens: a clear
  reading plans nine steps within 80 columns, the front card of the plan is the
  front card that `grain-ww brix stack` reads (on a pen board and on the real
  board), each refusal reads by name in a planted pen with the first fault of
  the verse hiding the faults behind it, and three faults in pen copies of the
  source (a refusal removed, the marker of an open card moved, a bound moved)
  each read by name.

The 53 rows add about 65 seconds to a lap of 8 to 10 minutes. To run one by
hand:

```sh
sh tools/fixtures/r/rye_build.sh modules/blaze/src/weave_merge_witness.rye \
  -femit-bin=tools/.build/blaze_weave_merge
tools/.build/blaze_weave_merge
```

## Building

Any file builds directly; delivery files add `-lc` for sockets:

```
rye build blaze/recall_lap1.rye -femit-bin=blaze/bin/recall-lap1
rye build blaze/recall_batch_delivery.rye -lc -femit-bin=blaze/bin/recall-batch-delivery
```

Every file keeps the width laws the parity suite checks: fixed integer widths in authored code, `usize` only at the inherited-std seam with an adjoining cast, no tabs.

---

*May every name keep faith with its bytes. May each new ring import the last and leave it standing. And may a reader arriving here find the whole family legible in one calm page.*
