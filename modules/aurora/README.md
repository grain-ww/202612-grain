# Aurora -- the dawn a machine wakes into

**Language:** EN
**Stamp:** `20261205.200100` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Checkable -- ten stages wake at 32 and at 64 bits, and
[`tools/aurora/aurora_stage_hub_witness.rish`](../../tools/aurora/aurora_stage_hub_witness.rish)
holds every sentence, exit status, and image to
[`stages.kyri`](stages.kyri)
**Where this sits:** home is [`../../README.md`](../../README.md) - a first
hour in your hands is
[`../../docs-geode/tutorials/the-first-hour.md`](../../docs-geode/tutorials/the-first-hour.md)
- the whole path from a bare machine to a signed, sandboxed home is
[`../../SOURCE.md`](../../SOURCE.md)

---

## What Aurora Is

Aurora is the dawn a machine wakes into: the boot, the first light between a
cold processor and a living system. The fuller vision -- RISC-V cohesion, a
flow of named values, content-addressed stages, owner keys -- lives in
`yonder/external-research/20260617-195812_aurora-boot-riscv.md`, read forward
through the rethink in
`yonder/external-research/20260618-190312_decided-design-aurora-blaze.md`.
This folder holds the part that already breathes.

## The First Seed

Following Gall's Law -- a working complex system grows from a working simple
one -- Aurora begins with the smallest boot that runs. In `src/seed.rye`, one
hart wakes on a freestanding RISC-V machine, gives itself a stack, speaks a
single line over the console, and asks the machine to rest. Bare metal alone:
Rye's own toolchain aimed at the hart, and an emulator to wake in.

It is also the step where Rye and Aurora meet. Rye's north star asks it to
cohere with open hardware (`context/specs/rye-as-its-own-language.md`); a
freestanding RISC-V binary, built by Rye and run on a real emulator, is that
coherence made concrete -- and the same artifact is Aurora's first living
stage. One step, two roots fed.

## The Second Stage -- a Relay

The seed grows by one true step into the first *relay*. In `src/relay.rye`,
the boot becomes a flow of named values: stage one wakes and reads the
machine's identity, packing it into a small `Machine` value; stage two
receives that value, proves an invariant of it -- the base integer ISA must be
present for this code to run -- and speaks what it found; stage three rests.
Each handoff is a tail call, and a value travels with it: the
boot-as-flow-of-named-values idea
(`yonder/external-research/20260617-195812_aurora-boot-riscv.md`, `/986`) at
its smallest honest size. It reads real registers (`mhartid`, `misa`), proves
what it must, and hands off -- the shape every later stage takes.

## The Third Stage -- Naming on the Bare Hart

The relay carried a value; this stage proves the boot can *name* one -- with
cryptography, on the bare metal. In `src/named.rye`, a freestanding hart
hashes a message with SHA3-512, the very function Grain strengthened first,
and speaks the first 16 bytes of the content-name over the console. The hash
runs on the bare hart alone: every buffer lives on the stack, and the std
crypto runs exactly as it does in a hosted program. This is where Aurora's
bare-metal reach meets Blaze's content-addressing -- and the proof that
unlocks the rest: if the hash runs freestanding, so will the key agreement,
the seal, and the signature that compose an encrypted, content-named datagram
(`yonder/external-research/20260618-195512_encrypted-networking-riscv.md`,
`/982`).

The grid holds the name to a hash that the host computes: the checker
recomputes the SHA3-512 of the printed message and compares.

## The Fourth Stage -- the Sealed Datagram

The named hart proved the hash runs freestanding; this proves the *whole
sealed message* does. In `src/sealed.rye`, one bare-metal hart plays both
sides of a conversation: Alice seals a message to Bob -- key agreement
(X25519, from their Ed25519 identities), the seal (AEAD), the content-name
(SHA3-512), the attestation (Ed25519) -- and Bob verifies the attestation,
checks the name against the bytes, derives the same secret, and opens it. The
opened message is spoken over the console, with the bare hart as the only
machine beneath any of it.

The quiet proof hides in the content-name: it is *byte-for-byte the same* on
the bare hart as in the hosted program
[`../../languages/rye/tests/sealed_message_test.rye`](../../languages/rye/tests/sealed_message_test.rye).
The bion builds and runs that program, and the grid ties its `content-name`
line to the name that `sealed` and `posted` speak, at both widths. One value
model, hosted or freestanding -- the same sealed message either way. All that
remained for an encrypted datagram *between* two harts was the wire to carry
it.

## The Fifth Stage -- the Wire

The sealed stage left one thing for a datagram to travel *between* harts: a
wire. Following Gall's Law, the smallest wire that works comes first -- so
this stage proves two harts can pass *any* value before they pass a sealed
one. In `src/wire.rye`, the machine wakes with two harts (`-smp 2`). Each
gives itself its own stack; hart 0 writes a message into a mailbox in shared
RAM and raises a ready flag; hart 1 waits on the flag, reads the message, and
speaks it. A memory fence on each side keeps the order honest: the buffer is
published before the flag, and read only after it. This is the wire at its
most elemental -- shared memory and a flag, the mailbox a sealed datagram
rides. A lone hart waits for a partner that stays asleep, and the bound of the
wake ends it at status 124 (measured with `RYE_SMP=1`).

## The Sixth Stage -- a Sealed Datagram, Posted

The wire carries a value; the sealed hart sealed and opened one. This stage
unites them. In `src/posted.rye`, the machine wakes with two harts again.
Hart 0 (Alice) seals a message to hart 1 (Bob) -- key agreement, the seal, the
content-name, the attestation -- serializes the whole datagram into the
shared-memory wire, and raises the flag. Hart 1 reads the raw bytes off the
wire and, before trusting any of them, *shape-casts* them: a datagram shorter
than its header or longer than the wire is refused at the edge
(`yonder/active-designing/date/20260618/20260618-224812_shape-casting.md`),
and the hart ends at status 1.
Only then does Bob verify the attestation, confirm the content-name binds the
bytes, derive the shared secret from *his own secret and Alice's public key
off the wire*, and open the seal.

This is a sealed value crossing the wire between two harts -- the smallest
honest seed of Comlink
(`yonder/active-designing/date/20260618/20260618-224712_bounded-network.md`;
`yonder/external-research/20260618-212112_content-centric-messaging.md`,
`/985`). The wire here is shared memory between two harts; the next wire is a
device between two machines.

## Beside the Six

Four stages stand next to the ladder of six. The count of the ladder is a
Glow pin, `glow/gate-aurora-living-stages-eq-u32.glow`, which answers 1 for
exactly six living stages, and the grid holds the same number on its ladder.

- `src/roster.rye` speaks the channel roster that the hosted demo declares:
  five domains, four channels, and the four pairs.
- `src/roster_refuse.rye` carries a roster whose one channel names a single
  domain twice. The hart writes the refusing finisher, stays silent, and ends
  with status 1.
- `src/roster_unknown.rye` carries a channel that names a domain index the
  roster left undeclared. The hart ends the same way: status 1 and silence.
- `src/deciding.rye` is the boot that chooses. It reads the machine, picks a
  configuration path from the ISA it finds, names the choice with a config
  tag, and rests.

The refusing rosters are a paired witness: the bion plants a repaired copy of
`roster_refuse` and reads the refusal vanish by name (`ExitDrift` and
`SentenceExtra`), so the refusal stays a property that the tree holds.

## Build and Run

```sh
modules/aurora/run.sh                  # the seed (the default stage)
modules/aurora/run.sh relay            # a value flows across three stages
modules/aurora/run.sh named            # SHA3-512 content-naming
modules/aurora/run.sh sealed           # a whole sealed message
RYE_SMP=2 modules/aurora/run.sh wire   # two harts share a mailbox
RYE_SMP=2 modules/aurora/run.sh posted # a sealed datagram crosses the wire
modules/aurora/run.sh roster           # beside the six: the channel roster
modules/aurora/run.sh roster_refuse    # exit 1, silence
modules/aurora/run.sh roster_unknown   # exit 1, silence
modules/aurora/run.sh deciding         # the boot that chooses
RYE_WIDTH=64 modules/aurora/run.sh seed    # the same stage on a 64-bit hart
```

`run.sh` is a thin delegate to
[`tools/aurora/aurora_run.rish`](../../tools/aurora/aurora_run.rish), which
holds the flags in one place. It asks `rye build` for a freestanding RISC-V
ELF of the chosen stage -- Rye building its own bare-metal artifact, against
its own standard library -- and wakes it on QEMU's `virt` machine
(`qemu-system-riscv32`, or `qemu-system-riscv64` with `RYE_WIDTH=64`). The
seed prints:

```
Aurora seed: a hart woke on RISC-V, spoke this line, and halted.
```

Each wake leaves its image, its console text, and its exit status under
`tools/.build/aurora/rvWIDTH/`. The runner takes these knobs:

| Knob | Meaning | Default |
|---|---|---|
| `RYE_WIDTH` | width of the hart, 32 or 64 | 32 |
| `RYE_SMP` | harts of the machine, 1 to 4 | 1 |
| `RYE_STAGE_DIR` | folder of the stage sources | `modules/aurora/src` |
| `RYE_BUILD_DIR` | folder of the captures | `tools/.build/aurora` |
| `RYE_WAKE_SECONDS` | bound of one wake | 10 |

The two-hart stages (`wire` and `posted`) need `RYE_SMP=2`. A stage ends by
writing the machine's test finisher: status 0 asks the machine to rest,
status 1 is a refusal, and status 124 means the emulator cut a hart that kept
spinning. Two Comlink doors, `device` (`device_pattern` + `device_sealed` on two QEMU
machines) and `roster_pairs` (the four sealed pairs across virtio-net), now
wake live under `bion aurora_comlink_labs`
([`tools/aurora/aurora_comlink_labs_witness.rish`](../../tools/aurora/aurora_comlink_labs_witness.rish),
`Room: checkable`, held to the `lab` records of [`stages.kyri`](stages.kyri)).

## What Each Stage Says

The grid [`stages.kyri`](stages.kyri) is the one home of the exact sentences.
One record for each stage names its rung, its harts, its exit status, and
every line it speaks; read the table with
`tools/.build/aurora_stage_check show modules/aurora/stages.kyri`.

| Stage | Rung | Harts | Exit | What the hart does |
|---|---|---|---|---|
| `seed` | ladder | 1 | 0 | wakes, speaks one line, rests |
| `relay` | ladder | 1 | 0 | hands a value across three stages |
| `named` | ladder | 1 | 0 | names a message with SHA3-512 |
| `sealed` | ladder | 1 | 0 | seals and opens a whole datagram |
| `wire` | ladder | 2 | 0 | passes a word from hart 0 to hart 1 |
| `posted` | ladder | 2 | 0 | carries a sealed datagram across it |
| `roster` | beside | 1 | 0 | speaks five domains and four channels |
| `roster_refuse` | beside | 1 | 1 | refuses a domain named twice |
| `roster_unknown` | beside | 1 | 1 | refuses a domain left undeclared |
| `deciding` | beside | 1 | 0 | reads the machine, names a choice |

## Two Widths

Every stage builds and wakes at 32 bits and at 64 bits, and the console text
is byte-for-byte the same at both (62 sentences over 20 wakes). The 64-bit
build needs the `medany` code model, which the runner passes at both widths:
RAM begins at `0x8000_0000`, one address past the reach of the default model
at 64 bits, and the link reports `R_RISCV_HI20 out of range` until the model
changes. Each image is read back too: the ELF class matches the width, and
`e_machine` reads 243 (RISC-V).

## A Failed Proof Ends at Status One

Every stage carries the fail-stop form of the seed: a tripped invariant or a
refused check speaks one sentence, writes the fail word `0x0001_3333` to the
test finisher, and the machine ends at status 1. `relay`, `deciding`, and
`named` assert what they lean on. `wire` reads the length in the mailbox as
untrusted and refuses an empty word or one past 512 bytes. `sealed` and
`posted` refuse by name at each check of untrusted bytes: a malformed
datagram, a malformed sender key, a failed attestation, a content-name that
disagrees with the bytes, a weak shared secret, and a seal that fails to
open. The checker holds the fail word in ten of ten stage sources, and
`StageLacksFailWord` names a stage that loses it.

## The Bion

One bion keeps all of this true. `languages/rishi/bin/rishi run
tools/aurora/aurora_stage_hub_witness.rish` builds the checker
([`stage_check.rye`](stage_check.rye)) and proves it on embedded text, wakes
the ten stages at both widths through the very door of this README, and holds
each capture to the grid. It then plants eighteen drifts in a pen and reads
each refusal by name: a changed word (`SentenceDrift`), a refusing exit
(`ExitDrift`), a hart that spins on (`WakeTimedOut`), a repaired roster
(`ExitDrift` with `SentenceExtra`), a missing and an extra sentence, a 64-bit
image in a 32-bit slot (`ImageWidthDrift`), a file of other bytes
(`ImageNotElf`), a misreported name (`HostedNameDrift`, from the SHA3 digest
and from the hosted twin), a missing hosted capture (`HostedMissing`), a stage
that the grid leaves out (`SourceUnlisted`), a stage whose source file is
absent (`StageSourceMissing`), a ladder pin that counts seven
(`LadderPinDrift`), a posted datagram shorter than its header, a posted
datagram with one ciphertext byte altered, a relay whose proof is false (each
of these three must end at status 1 and speak its sentence), and a stage
that loses its fail word (`StageLacksFailWord`). The bion takes about 45
seconds.

## The Shape of the Folder

```
modules/aurora/
  README.md           <- this introduction
  stages.kyri         <- the grid: what each stage says and how it ends
  stage_check.rye     <- the checker that holds the captures to the grid
  run.sh              <- the door: build a stage, wake it (see Build and Run)
  layout.ld           <- where a stage lives in memory (RAM base, _start first)
  src/
    seed.rye          <- the first seed: a hart wakes, speaks, and halts
    relay.rye         <- a value flows across asserted stages
    named.rye         <- SHA3 content-naming on bare metal
    sealed.rye        <- a whole sealed message, freestanding
    wire.rye          <- two harts pass a value across shared memory
    posted.rye        <- a sealed datagram posted across the wire
    roster.rye        <- beside the six: the channel roster
    roster_refuse.rye <- beside the six: one domain named twice
    roster_unknown.rye <- beside the six: a domain left undeclared
    deciding.rye      <- beside the six: the boot that chooses
    kumara.rye        <- a link to ../../tally/kumara.rye, the identity helper
  glow/               <- the Glow desks and pedestals of Aurora
```

`src/kumara.rye` is a tracked link to `modules/tally/kumara.rye`: `sealed` and
`posted` import it as a file of their own folder, which is how a stage reaches
a sibling room while a `.rye` file imports only its own subtree.

## How It Grows

Each stage grew from the one before. A sealed datagram crosses shared memory
between two harts in `posted.rye`; the same sentence is due to cross
virtio-net between two machines through the Comlink labs that rest in the
archive. Beside the six, `deciding.rye` reads the machine and names the choice
of what comes next. Still ahead, as the other modules ripen: Tally's bounded
gardens for the boot's own memory, and Tablecloth describing the stages as
values. Bakery keeps the fusion build. Diffuser keeps the wake measurement.
The six living stages stay six until the count is told to move, and the Glow
pin and the grid move together when it is. The roadmap that holds these steps
lives in `construction/ROADMAP.md` of the work tree.

## Living Witnesses (Registry Bions)

Verified against `tools/witness/registry.kyri` on every lap:

- `bion aurora_stage_hub` -- wakes all ten Aurora RISC-V stages at 32 and 64 bits under QEMU `virt` and checks all 62 sentences, ELF widths, SHA3-512 names, and fail-stop refusals.
- `bion aurora_comlink_labs` -- wakes all three two-VM virtio-net Comlink labs (`device_pattern`, `device_sealed`, `roster_pairs` -- six RV64 QEMU VMs) and checks every sentence and exit status against `stages.kyri`, refusing `SentenceDrift` and `ExitDrift` by name.
- `bion blazepod_rv64_glasswall` -- proves Ring-0 RV64 glasswall integration beside Tally.
- `bion aurora_originals_leg` -- proves Blazepod `evaluate_hart0_pins` answers all 16 5-pin Glasswall vectors of `gate-riscv-hart-boot.glow` (`mill 5 4`) beside `ring0_twins.rye`.

---

*May the first light be gentle and sure: a hart waking, a single true line
spoken, and a clean rest -- the dawn the rest of the system grows into.*
