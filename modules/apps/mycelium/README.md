# Mycelium -- Grain's consensus protocol

**Language:** EN
**Stamp:** `20261201.230353` (EST)
**Status:** Living (`Room: mixed` -- the consensus season builds and proves itself over demo seeds, and the sky beneath its nodes stands checkable in its geometry, its wheel, its names, and its profiles; the join of two 375-seat ballot boxes, the issue of satellites by their moons, and the binding of ships to numbers are vision until their witnesses stand)
**Where this sits:** home is [`../README.md`](../README.md) - a first hour in your hands is
[`../docs-geode/tutorials/the-first-hour.md`](../../../docs-geode/tutorials/the-first-hour.md) - the whole
path from a bare machine to a signed, sandboxed home is [`../SOURCE.md`](../../../SOURCE.md)
**Voice:** Kyri
**Style:** Gauge, Door setting (see [`../context/GAUGE_STYLE.md`](../../../context/GAUGE_STYLE.md))
**Kin:** the *why* beneath this directory -- [`../foundations/20260825-211055_mycelium-the-consensus-protocol.md`](../../../foundations/20260825-211055_mycelium-the-consensus-protocol.md) - the road that opened it -- [`../active-designing/date/202608/20260816-205859_double-seat-expansion-eight-seasons.md`](../../../active-designing/date/202608/20260816-205859_double-seat-expansion-eight-seasons.md) (Chapter D) - the sky beneath its nodes -- [`../active-designing-2/sky-of-five-ranks.md`](../../../active-designing-2/sky-of-five-ranks.md)

**Mycelium** is Grain's own consensus protocol -- the way many mutually distrusting nodes arrive at one shared history of who holds what. Each node checks every fact for itself, and the order of the signed facts takes the place of a leader and of a central book. The name is the picture: underground, a fungal mycelium binds many separate threads into one living network that feeds a whole forest floor while every thread stays an equal peer. A **Cord** bundles many validators' signed blocks the same way -- many threads, one strand, one agreed order.

This directory is the code. The [foundation](../../../foundations/20260825-211055_mycelium-the-consensus-protocol.md) holds the *why* and the lineage; this README is the *map*, so a reader meeting Mycelium for the first time can find any part from one page and see which parts stand checkable today.

## The one law beneath every part

> **The order is decided once, by everyone, and read by everyone the same way.**

A balance is read rather than written. Every node computes it as a **pure function of the agreed order** over signed facts. A contest -- two spenders reaching for one coin, a validator set trying to rotate, a world trying to move -- is *resolved* by the order that every honest node already holds, in place of an authority that arbitrates. The first move in the order wins, and the later move becomes a lawful pass or a named refusal. The resolution reads only bytes that each node already holds, so two nodes reach the identical verdict independently.

## The lineage -- thanks to two ancestors

Mycelium descends from two ancestors, studied clean-room and thanked plainly, every line here written from our own understanding ([gratitude-licenses](../../../yonder/rules-claude-era/gratitude-licenses.md) - [the Urbit reframe](../../../yonder/rules-claude-era/urbit-reframe.md)):

- **TigerBeetle** gives *determinism and static allocation* -- every bound named at construction -- the batching insight, and the three signatures of double-entry value movement: the two-phase transfer, the linked chain, and the timeout.
- **Mysticeti** gives *order read from an uncertified DAG by a deterministic commit rule* -- a leaderless mesh of signed blocks is enough, a round of certificates is unneeded, and a pure walk over the mesh yields one order that every honest node computes alike.

## The sky beneath the nodes

Every node of a Grain network holds one number in the sky, and the number tells a router what it needs: the rank of the node, its sponsor, and the peers that it reaches. The model page ([`sky-of-five-ranks.md`](../../../active-designing-2/sky-of-five-ranks.md)) is the one home of the sky itself; this section reads the sky from the side of the nodes. Each row names its room, and a `checkable` row names the witness that holds it.

| What stands | Room | Witness path |
|---|---|---|
| A sky of 15 galaxies, 5 stars to a galaxy, 5 planets to a star, 5 moons to a planet, and 5 satellites to a moon holds 9,375 points; each number decodes to one place and encodes back | checkable | [`topology.rye`](../../comlink/topology.rye) (selftest, bion `topology` of `tools/witness_all.rish`) |
| A point's rank is the tier of its number (below 15 a galaxy, below 75 a star, below 375 a planet, below 1,875 a moon, then a satellite) | checkable | the same selftest |
| A sponsor is the number modulo the size of the rank above, and a chain of sponsors reaches a galaxy in at most four steps | checkable | the same selftest |
| The hops between two points are the walk to their nearest shared ancestor | checkable | the same selftest |
| The Calfive wheel reads each commit count as a point of the sky | checkable | [`calfive_wheel.rye`](../../sundial/calfive_wheel.rye), bion [`calfive_and_stamp_name_witness.rish`](../../../tools/sundial/calfive_and_stamp_name_witness.rish) |
| Each of the 9,375 points wears a plain name from its rank and number (`grain-ww sky-name N`) | checkable | [`sky_names.rye`](../../sundial/sky_names.rye), bion [`sky_names_witness.rish`](../../../tools/sundial/sky_names_witness.rish) |
| The profiles `council.brix`, `compass.brix`, and `five.brix` agree with the geometry in all five fan-outs | checkable | [`sky_loader.rye`](../../comlink/sky_loader.rye), bion [`sky_profile_witness.rish`](../../../tools/comlink/sky_profile_witness.rish) |
| The elder council collects its ballots in a bitset box, and two offline piers that hold overlapping yes ballots join by `OR` to exactly four fifths of the seats, the constitutional tier (a second join leaves the count as it was, and a pier that holds a ballot against is refused by name, because the elder box keeps the direction of each seat only in its counts) | checkable | [`council_mycelium_weave.rye`](../../comlink/council_mycelium_weave.rye), bion [`husk_tablecloth_council_puddle_clock_witness.rish`](../../../tools/husk/husk_tablecloth_council_puddle_clock_witness.rish) |
| The council of 375 seats seats the planets of the five-rank sky: a seat decodes through the geometry, the ballot box holds 375 bits in six words with nine spare bits at zero, and the tiers read 225 of 375 (exactly 3/5) and 300 of 375 (exactly 4/5), each refusal by name | checkable | [`council_375.rye`](../../comlink/council_375.rye), bion [`council_five_witness.rish`](../../../tools/comlink/council_five_witness.rish) |
| Two piers of the council of 375 seats join by `OR` to exactly 300 of 375 (four fifths): a second set of six words keeps the direction of each ballot, the counts fold again from the bits, a second join leaves the box as it was, a ballot against stays on its side, and a join is refused by name for a tier or a proposal that differs, a seat that voted both ways, a spare bit, or a yes bit lacking its vote | checkable | [`council_375.rye`](../../comlink/council_375.rye) (`join`), bion [`council_five_witness.rish`](../../../tools/comlink/council_five_witness.rish) |
| The same ratio of votes reads one verdict in the seated council and in the council of 375 seats (every fifteenth from 0 to 15, in both tiers) | checkable | [`council_parity.rye`](../../comlink/council_parity.rye), the same bion |
| Each of the 375 seats signs its own peer card with Ed25519, a stale, repeated, forged, or stolen card is refused by name, and every pair of seats routes in at most five hops through the geometry | checkable | [`constel_375_discovery.rye`](../../comlink/constel_375_discovery.rye), bion [`constel_five_discovery_witness.rish`](../../../tools/comlink/constel_five_discovery_witness.rish) |
| Fifteen galaxy piers of 25 seats settle by Dimeroll with the sum at zero, and a Puddle rollout enacts at 300 of 375 (12 of 15 galaxies) after its digest and signature verify | checkable | [`council_375_testnet.rye`](../../pond/testnet/council_375_testnet.rye), bion [`council_five_testnet_witness.rish`](../../../tools/comlink/council_five_testnet_witness.rish) |
| The programs that seat a world (the settlement protocol and its names, the tablecloth, and the pond apps), the keys of kumara, and the views of Vantage read their numbers from the geometry, so each runs in the seated sky and in a pen whose seated sky has five ranks, and three fixtures regenerate byte for byte | checkable | [`sky_consumers_witness.rish`](../../../tools/comlink/sky_consumers_witness.rish) |
| Two offline piers join their 375-seat ballot boxes by `OR`, as the weave does for the seated council | vision | the weave takes the six-word box when the seated council switches to the five-rank sky |
| A satellite is issued by its moon, and the count stays closed inside the moon's | vision | the decision of `20261201` in the model page; the issue joins the tree with its witness |
| A ship of a constellation takes its place from a sky number | vision | the constellation derives each identity from its name today, and the number joins the tree with its witness |

### How a council seat and a sponsor chain place a node

A number in the sky gives a node two places. The first is its **seat**: the planets of the sky are the seats of the council, a ballot box holds one bit for each seat, and the weave joins the boxes of regional piers into one count (the elder council and the council of 375 seats each join their boxes, and the box of the 375 seats keeps the direction of each ballot). The second is its **sponsor chain**: the number modulo 1,875, 375, 75, and 15 names the moon, the planet, the star, and the galaxy above it, so a node reaches its sponsors by arithmetic and any two nodes meet at a known ancestor. A registry stays unneeded, because the number holds the place. The geometry and the weave stand checkable (the rows above), and the binding of a Mycelium ship to a number is the last vision row of the table.

### What the satellites add

The satellite is the fifth rank: five satellites to a moon, 9,375 points in all. Checkable today: each satellite number reduces to its moon's number by modulo 1,875, and every satellite reaches its galaxy in at most four sponsor steps (the selftest of the geometry). The design adds the rule that a moon issues its satellites, so the count stays closed and every identity arrives with a sponsor chain and a place in the calendar; custody stays first, because a satellite lives inside its moon's count and a key roots every identity. The issue by a moon is the design decision of `20261201`, and it stays in the vision room until its witness stands.

## How to read a module

Each family names a **base module** that fixes one crux, and stands beside a small set of companions that share its name:

| Suffix | What it holds |
|--------|---------------|
| *(base)* | the primitive itself -- bounded, asserted, refusing by name |
| `_kyri` | the same fact **travels as text** -- a `format ...-v1` Kyri record that round-trips |
| `_true` | reads a **real on-disk fixture** from [`corpora/`](corpora/), a second tool cross-reading the same bytes |
| `_knot` | **composition** -- the primitive checkpointed or joined with another |
| `_fixture_gen` | the **reproducible generator** that emits a `corpora/` fixture byte-identically |
| `_bench` | a **measured** run where throughput is load-bearing |

A module proves itself when it runs with the argument `selftest`, and a clean run is the witness for the claim that its line below makes ([the two rooms](../../../context/TWO_ROOMS.md)). The witness path of a claim in the map is the module it names, and the archived witnesses of the season rest in `yonder/tools-waymark-era/m/` as `mycelium_<name>_witness.rish`.

## The map -- nine families

### Identity and signing
- [`kumara.rye`](../../tally/kumara.rye) -- deterministic keypair derivation and Ed25519 signing at the seam; identical seeds yield identical keys, so a name can *be* an identity. (Canonical target: [`../../tally/kumara.rye`](../../tally/kumara.rye).)

### Supply and fold
- [`fold.rye`](fold.rye) -- the Mycelium supply read as a pure fold over signed facts; non-negative at every prefix, an overdraw or an unknown fact-kind refusing whole. Every ledger move rests on this refusal logic.
- [`fold_persist.rye`](fold_persist.rye) -- the fold state carried across a cellar-shaped sleep and rebuilt identical.

### Core consensus -- the Cord
- [`cord.rye`](cord.rye) -- one agreed order read from a mesh of signed blocks; acyclic by construction, the commit a canonical topological walk (round, then author key, then block hash) identical at every honest node regardless of arrival order.
- [`cord_batch.rye`](cord_batch.rye) -- many facts sealed under one signature; batched and single-fact histories fold to byte-identical supply, so batching changes throughput and leaves the meaning as it was.
- [`cord_byzantine.rye`](cord_byzantine.rye) -- the leaderless DAG survives equivocation: one author speaks at most once per round, a second block at the same round refusing `Equivocation`.
- [`cord_knot.rye`](cord_knot.rye) -- a cord checkpointed across a cut, the order surviving the seam.

### Contest decided by order
The one law applied where two moves reach for the same thing.
- [`till.rye`](till.rye) -- a contested draw from a *shared treasury* decided by order; the first draw takes the coins, a later overdraw becomes a lawful pass when it lost a race and a refusal when the treasury lacked the coins from the start.
- [`purse.rye`](purse.rye) -- the same double-spend resolution *per account*, over each holder's received-so-far.
- [`tenure.rye`](tenure.rye) -- a contested **name** decided by the same order; the first claim in the agreed sequence holds it, a later claimant lawfully losing.
- [`pledge.rye`](pledge.rye) -- the **two-phase transfer** (reserve now, post or void later), settled exactly once; equivocation between post and void resolved by order.
- [`lapse.rye`](lapse.rye) -- a two-phase transfer with a **timeout measured in order-position** in place of wall-clock time; a post at or past the deadline finds the pledge already lapsed.
- [`braid.rye`](braid.rye) -- a **linked atomic chain**: several transfers share one braid id and settle together or stay unsettled; when any link overdraws, every coin stays where it was.

### Ledger and quorum proofs
- [`statement.rye`](statement.rye) -- one account's projected position (balance - reserved - received - pledge lines) read from the resolved ledger; reserved equals the sum of open outbound pledges, statements conserving across accounts by assertion.
- [`voucher.rye`](voucher.rye) -- a node's signed attestation of a holder's position, **bound to the order-head** inside the signature, so a reading stays tied to the order it was true for; it verifies offline.
- [`chorus.rye`](chorus.rye) -- a quorum of independent Vouchers agreeing on one order-head - account - position, signers proven distinct (each signer counted once) and meeting a Byzantine threshold.

### Authority and rotation
- [`muster.rye`](muster.rye) -- a known, bounded validator set with a Byzantine threshold `n - (n-1)/3` **derived from its size** on each use; a quorum padded with a stranger's key refuses whole.
- [`warrant.rye`](warrant.rye) -- a validator set rotates **only when the current quorum certifies its successor** by signature over a content-address digest; the successor waits for that signature in place of crowning itself.

### Fleet orchestration -- many sovereign worlds
- [`puddle.rye`](puddle.rye) -- a fleet places each **world** (a bounded Rye whole with its own Pond and Kumara identity) at exactly one **host** by a rule every node computes alike: highest weave-score, `SHA-256(domain - world-id - host-pk)` (the rendezvous/HRW idea, clean-room). An oversubscribed fleet refuses whole rather than strand a world.
- [`puddle_fleet_fixture_gen.rye`](puddle_fleet_fixture_gen.rye) -- the four-host, six-world fleet the Puddle rungs read, rendered to a `format puddle-fleet-v1` record byte-identically every run, so the on-disk fixture is what the Puddle emits and a hand-made mock stays out. Its name carries a base of its own (`puddle_fleet`), which is why the map names it directly.
- [`puddle_convergence.rye`](puddle_convergence.rye) -- when a host departs, **only its worlds re-berth** (HRW's minimal-disruption property), every surviving world byte-identical.
- [`freight.rye`](freight.rye) -- a world carries its **whole signed ledger** to its new berth and arrives reading the byte-identical position it held before; a carrier that flips one fact byte is caught `FreightTampered`.
- [`freight_conservation.rye`](freight_conservation.rye) -- the *whole fleet's* state is conserved across a healing, the sum read before a host departs equal to the sum read after, proven *through* the migration.

### Cross-world value -- settlement across shards
- [`portage.rye`](portage.rye) -- value carried **between two worlds** that hold separate total orders, bound by a content digest over `id - amount - from - to_world - to_account`; the receiving world credits only a digest it can verify against the sending world's burn, so every correspondent is checked.
- [`portage_atomic.rye`](portage_atomic.rye) -- the crossing lands on **both worlds or stays staged** (stage - commit - revert), the Pledge's two-phase atomicity widened from two phases to two shards; the sum across both worlds stays whole.

### Dev-net -- a constellation you can boot by name
- [`constel.rye`](constel.rye) -- a named, reproducible test constellation whose every ship identity is a **pure function of its name** (`seed = SHA-256(name)`), so the whole network is determined by a list of names alone; names obey the [placeholder-ship-names law](../../../yonder/rules-claude-era/placeholder-ship-names.md) and always stay distinct from a live `@p`.
- [`constel_depart.rye`](constel_depart.rye) -- a constellation tolerates `f` ships down and honestly fails `BelowQuorum` at the `(f+1)`th.
- [`rehearsal.rye`](rehearsal.rye) -- the constellation rehearsal: three ships practice the pen rounds on one machine -- one pen and one derived spine from any arrival order, a sleeper caught up by replay, a full-voice Testament closing the round; the wire crossing lives in [`../comlink/rehearsal_wire.rye`](../../comlink/rehearsal_wire.rye).
- [`testament.rye`](testament.rye) -- a named constellation's verdict travels as an **offline certificate**, verifiable holding only the roster *names*: a keeper a world away boots the exact roster, derives the threshold, and confirms the sealed voices are the constellation's own, and a Dag stays unneeded. A stranger's valid voice refuses `NotMember`.
- [`testament_fault.rye`](testament_fault.rye) -- a Testament sealed with `f` ships down still names the whole roster, so the verifier measures survivors against the full threshold.

**The intelligence reading the ledger** lives one directory over, in [`../pond/apps/`](../../pond/apps) -- `ledger_query.rye` and its companions carry the same Lantern-shaped Q-vane voice every other Grain module speaks, reading the resolved ledger back in a form a hand can follow.

**Shared from Tally by direct relative import**, so one implementation serves both rooms: [`parse_int.rye`](../../tally/parse_int.rye) (strict-by-default integer parsing, a leading zero refused), [`copy.rye`](../../tally/copy.rye) (the disjoint copy with both preconditions asserted), and [`str_repeat.rye`](../../tally/str_repeat.rye) (the repeated string of the Tally seam), beside `kumara.rye` above, which the first family names.

Supporting the nine: [`refusal_storm.rye`](refusal_storm.rye) gathers five primitives refusing loudly in one witness; [`ship_sol.rye`](ship_sol.rye) seals a `.sol` proof as a Kumara-signed fact; [`build_bounds.rye`](build_bounds.rye) asserts the season's ceilings match the seated Brix.

## Build and prove

Every module builds with `rye` and proves itself when it runs. To read one primitive end to end, from the root of the tree:

```
sh tools/fixtures/r/rye_build.sh modules/apps/mycelium/cord.rye -femit-bin=tools/.build/cord
tools/.build/cord selftest
```

The run prints one line that states what the primitive proved. Every other family runs the same shape -- swap `cord` for `purse`, `pledge`, `muster`, `puddle`, `portage`, `constel`, `testament`, and the rest (the `_true` readers take `selftest` or `measure`, and a fixture generator prints its record). The map reaches every module of the directory, and one command holds it:

```
sh tools/fixtures/m/mycelium_map_roster_scan.sh
```

## The surface, counted

Measured on `20261201` by building each module once and running it with `selftest`.

| What | Count |
|------|-------|
| Rye modules in the directory (4 of them symlinks into other rooms) | 101 |
| Modules that build today | 101 |
| Module selftests that run clean | 87 |
| Fixture generators whose output equals its fixture byte for byte | 14 |
| On-disk Kyri fixtures ([`corpora/`](corpora/), `@embedFile`-bound) | 14 |
| Archived witnesses (`yonder/tools-waymark-era/m/`) | 81 |

## The two rooms -- what runs, and what waits for a hand

Everything in the map runs over demo seeds: a demo keeper seed, a demo ledger, and one machine hold the whole season. The protocol is proven there, and the world-touching acts wait, each behind a custody gate that stays in the keeper's own hand (`construction/ITINERARY.md`):

- **Comlink-served** -- a node fetching a live roster, a moving world's freight, or another shard's out-fact over the real network reaches the serve gate.
- **A real Aurora host** for any world reaches the provisioning gate and the maintainer's own Kumara instance.
- **Real value** across a Portage reaches the funds gate, where licensed counsel stands.
- **The sky beneath the nodes** keeps the join of 375-seat boxes, the issue of satellites, and the binding of ships to numbers in the vision room until their witnesses stand (the table above names each one).

This is the honest shape of the season: a consensus protocol whole and witnessed in the sandbox, its every real-world crossing marked and waiting -- custody first, always.

---

*Underground, every thread carries a little of the forest, and the forest is fed. So may Mycelium bind many distant nodes into one honest history -- every coin conserved, every quorum earned, every belief a keeper can boot from a handful of names and know true. May the order be decided once and read by all the same, and may this directory stay a plain, glad door into it on its ten-thousandth quiet day.*
