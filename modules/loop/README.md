# Loop -- many hands, one honest seal

**Language:** EN
**Stamp:** `20261205.180030` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- all five Loop stones live on metal):
[`lane_fold.rye`](lane_fold.rye) keeps eight laws
([`tools/loop/lane_fold_witness.rish`](../../tools/loop/lane_fold_witness.rish),
`19,516` states),
[`glow/gate-lease-disjoint.glow`](glow/gate-lease-disjoint.glow) restates Law 1
in citizen Glow held by [`lease_glow_bijection.rye`](lease_glow_bijection.rye)
([`tools/loop/loop_glow_lease_witness.rish`](../../tools/loop/loop_glow_lease_witness.rish)),
[`lane_facts_reader.rye`](lane_facts_reader.rye) replays and traces
[`lane-facts.kyri`](lane-facts.kyri)
([`tools/loop/loop_lane_facts_witness.rish`](../../tools/loop/loop_lane_facts_witness.rish)),
and [`agent-doors.kyri`](agent-doors.kyri) registers Claude Code subagent
doors (`yonder-ww/models/claude/dot-claude/agents/`) alongside the Gemini
session door (`.gemini/agents/session-lane.md`) under
[`tools/loop/loop_agent_doors_witness.rish`](../../tools/loop/loop_agent_doors_witness.rish).
**Where this sits:** home is [`../../README.md`](../../README.md) - how reds
hold the line is [`../../context/STANDFAST.md`](../../context/STANDFAST.md) -
the fourth hour meets parallel lanes in
[`../../docs-geode/tutorials/005-the-fourth-hour-parallel-agents-and-skills.md`](../../docs-geode/tutorials/005-the-fourth-hour-parallel-agents-and-skills.md)
- walk one live lease end to end in
[`../../docs-geode/tutorials/010-walking-one-lane-lease-on-metal.md`](../../docs-geode/tutorials/010-walking-one-lane-lease-on-metal.md)

---

## What Loop Is

One captain commits one movement at a time today. The tree is ready for many
hands: Claude Code sessions, Gemini sessions, and human stewards can each tend
a lane of the Husk board at once. Parallel work earns its keep when the
coordination is explicit, bounded, and provable, so that speed comes from
structure and every merge reads as plain as a ledger. Loop is that structure.
Its first stone is one pure fold over the facts of a lane tree, written in Rye
with fixed arrays and zero allocation, and the proof that the fold keeps seven
laws.

## The Words

Every word reuses a name that the tree already teaches.

| Word | Plain meaning | Name it reuses |
|---|---|---|
| **Card** | one bounded step with named gates | a Husk movement card |
| **Lane** | one agent's line of work | a Blaze peer |
| **Lease** | a time-boxed claim on one card and its paths | a Caravan lease |
| **Fact** | one signed record of a lane event | a Blaze revision |
| **Seal** | the captain's merge of finished lanes into one commit | a Calfive movement |
| **Red** | something wrong that holds the line | a Standfast red |

Lane 0 is the captain. Every other lane opens under a parent lane, so the
lanes form a tree.

## The Five Facts

A caller writes five kinds of fact. The sixth record of the design, the
refusal, is what the fold writes back.

| Fact | Writer | Carries |
|---|---|---|
| `lane-open` | the lane itself | the lane and its parent lane |
| `lease-grant` | the captain | a lane, a card, a set of paths, an expiry |
| `lease-renew` | the lane | a card and a later expiry |
| `result-submit` | the lane | a card whose work is ready |
| `merge-seal` | the captain | the lanes whose submitted cards fold into one commit |

`step` folds one fact into the state. It answers null for an accepted fact, or
the name of the refusal, and a refused fact leaves the state whole.

## The Seven Laws

| Law | What the fold keeps | Refusals that guard it |
|---|---|---|
| **Disjoint ownership** | unsealed leases own disjoint path prefixes | `PathsOverlap`, `NoPaths`, `UnknownPath` |
| **Conservation of cards** | open, leased, and sealed cards sum to the board, and a card counts once | `CardNotOpen`, `NoSuchCard`, `LeaseNotLive`, `NotYourLease` |
| **Bounded tree** | depth, fan-out, lanes, cards per lane, and paths per lane stay inside the bounds | `TooManyLanes`, `TooDeep`, `TooWide`, `TooManyCards`, `TooManyPaths`, `LaneExists`, `LaneIsCaptain`, `NoSuchLane`, `ParentClosed`, `LaneClosed` |
| **One seal writer** | only the captain writes a seal, in (stamp, lane) order | `NotCaptain`, `BadWriter`, `EmptySeal` |
| **Termination** | every lease carries an expiry that the fold enforces, so every lane releases its card in finite time | `LeaseNotLater`, `LeaseTooLong`, `NoExtension` |
| **Determinism** | a ledger folds to one state whatever order it arrives in | `StampBehind` |
| **Standfast** | a seal waits while an open red names a path of a card it would seal | `RedOpen` |
| **Frontier order** | every leased, submitted, or sealed card has all declared `needs` sealed | `OffFrontier` |

The 26 refusals are the whole vocabulary of the fold, and each one has a
witness.

## Time and Order

Each fact carries a one-clock stamp. `replay` sorts a ledger by a total key
(stamp, writer, kind, lane, card, parent, expiry, paths, lanes), so the
digest of the final state depends on the set of facts alone, whatever the
order of arrival. Two consequences follow, and each is a feature:

- A fact that depends on another carries a later stamp. At one stamp the
  captain's facts (writer 0) sort before the lanes' facts, so a grant at the
  same stamp as the `lane-open` of its lane folds first and is refused with
  `LaneClosed`.
- A lease ends at its expiry, including a lease whose result is submitted.
  The captain seals before the lease ends, or the card opens again and the
  paths return to the pool. A lease is renewed only while it is still live,
  and a lease lasts at most `lease_ticks` past the stamp of its grant or
  renewal.

## The Bounds

The fold takes its bounds as data. `real_bounds` holds the bounds of the real
tree, and the proof universe holds smaller ones so that every bound can bite.

| Bound | Real tree | Proof universe | Where the real value comes from |
|---|---|---|---|
| depth | 3 | 1 | Claude Code nests subagents three layers by default |
| lanes | 20 | 3 | Claude Code runs 20 subagents at once by default |
| fan-out | 5 | 2 | Calfive counts in fives, and teams of three to five suit a captain |
| cards per lane | 6 | 1 | five or six tasks for a teammate |
| paths per lane | 64 | 1 | a Grain choice: one bit of a 64-bit mask for each path |
| lease | 120 ticks | 2 | a Grain choice: two hours, in minutes |
| cards on the board | 128 | 2 | the capacity of the Husk stack |

## How the Proof Works

Proving here means **bounded exhaustive checking**, in three parts that
`lane_fold selftest` runs together.

1. **Fourteen scripted witnesses**, a welcome and a refusal for each law, plus
   one pinned witness of the real bounds (the sixth child of the captain is
   refused with `TooWide`, the fourth layer with `TooDeep`, the seventh card
   of a lane with `TooManyCards`, a lease of 121 ticks with `LeaseTooLong`).
2. **The state search.** `explore` walks every state that the facts of the
   universe (three lanes, two cards, three paths, three stamps, and 243 facts
   with the noise that earns each refusal its witness) can reach, applies
   every fact to every state, and checks laws 1 to 5 on each result and law 7
   on each seal: 13,502 states over 3,280,986 transitions, at depth 8, with
   an open red and with every red closed. A recount of the board checks the
   counters that the fold keeps, and a refused fact must leave the state
   whole.
3. **The order search.** `determinism` folds every multiset of up to three
   facts of one stamp in every arrival order and compares the digests of the
   state and of the refusals: 95,283 multisets in 558,009 orders.

Every one of the 25 refusals must be reached by some witness, or the selftest
reads red.

Each line of the fold that enforces a law carries a `// lawN` tag. The bion
plants a mutation for each law by neutralizing the tagged lines in a copy of
the source and reads the search turn red by the name of that law, with a
counterexample that the search prints step by step:

```
RED: lane_fold -- Law 1 DisjointOwnership broken with reds 0b0: cards 0 and 1
overlap on paths 0b1 and 0b1
  1. stamp 1: lane 1 opens under lane 0 (writer 1)
  2. stamp 1: lane 2 opens under lane 0 (writer 2)
  3. stamp 1: lane 1 gets card 0, paths 0b1, expiry 3 (writer 0)
  4. stamp 1: lane 2 gets card 1, paths 0b1, expiry 3 (writer 0)
```

## Run It

```sh
sh tools/fixtures/r/rye_build.sh modules/loop/lane_fold.rye \
  -femit-bin=tools/.build/lane_fold
tools/.build/lane_fold selftest      # witnesses, both searches, coverage
tools/.build/lane_fold explore       # the state search alone
tools/.build/lane_fold determinism   # the order search alone
tools/.build/lane_fold show          # the bounds and the size of the universe
languages/rishi/bin/rishi run tools/loop/lane_fold_witness.rish # bion
sh tools/fixtures/r/rye_build.sh modules/loop/lane_facts_reader.rye \
  -femit-bin=tools/.build/lane_facts_reader
tools/.build/lane_facts_reader trace modules/loop/lane-facts.kyri
tools/.build/lane_facts_reader replay modules/loop/lane-facts.kyri
languages/rishi/bin/rishi run tools/loop/loop_lane_facts_witness.rish # bion
languages/rishi/bin/rishi run tools/loop/loop_glow_lease_witness.rish # bion
languages/rishi/bin/rishi run tools/loop/loop_agent_doors_witness.rish # bion
```

The selftest takes about 3 seconds, and the bion about 11 seconds with its
eight pens.

## Agent Doors (`Room: checkable`)

- **Claude Code subagent lanes (Husk-generated in `yonder-ww/`):**
  [scribe](../../yonder-ww/models/claude/dot-claude/agents/scribe.md),
  [prover](../../yonder-ww/models/claude/dot-claude/agents/prover.md), and
  [reviewer](../../yonder-ww/models/claude/dot-claude/agents/reviewer.md).
- **Gemini session lane:**
  [`../../.gemini/agents/session-lane.md`](../../.gemini/agents/session-lane.md).
- **Shared door table:** [`agent-doors.kyri`](agent-doors.kyri).

---

*May every lane find its own clear ground, may the seal land in one honest
order, and may many hands make the tree lighter.*
