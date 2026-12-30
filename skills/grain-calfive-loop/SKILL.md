---
name: grain-calfive-loop
description: Guides one Calfive movement per wake, reds first, then one step.
  Use when a recurring wake in a Grain tree needs its shape, from reading the
  board and measuring through standing fast, taking the front card, proving it,
  committing as Sign and plain title, recording, sending, and closing with the
  next recommendation.
license: CC-BY-4.0
compatibility: Describes a procedure for agents that can run shell commands
  inside a Grain checkout, with git and grain-ww on the path.
metadata:
  grain-voice: kyri
  grain-style: gauge
  grain-room: checkable
  grain-tame: bounded
  grain-stamp: "20261201.020505"
---

# Grain Calfive Loop -- One Movement per Wake

A movement is the atomic unit of Calfive: one bounded step, proven on metal and
committed once. A wake runs the same nine beats whether a person, a scheduler,
or an agent drives the loop. Full pages in the Grain tree:
`docs-geode/architecture/calfive-fifteen-signs-and-torus-synthesis.md` and
`context/STANDFAST.md`.

## The Wheel in Brief

- Capacities run 15, 75, 375, 1875, and 9375 for orbit, quest, journey, section
  (equinox), and chapter. Each tier holds five of the tier below it, and one
  orbit holds fifteen movements.
- The latest commit holds position `(commit_count - 1) % 15 + 1`, and the next
  commit takes `commit_count % 15 + 1`. `grain-ww round-load` prints the
  position, sign, element, and goal, and `grain-ww movement` prints the current
  position.
- The fifteen signs run Aries, Taurus, Gemini, Cancer, Leo, Virgo, Libra,
  Scorpio, Sagittarius, Capricorn, Aquarius, Pisces, then three sky seats:
  Cardinal Sky, Fixed Sky, and the closing sign that ends the orbit.
- The Husk board is a prepend-to-front stack, and the front card is the last
  unchecked line of the board's checklist.

## The Nine Beats

1. **Read.** Open the standing prompt and the newest expanding prompt, then the
   door of the active project and the front card of the Husk board.
2. **Measure.** Run `grain-ww movement` and
   `git log --since='3 days ago' --oneline`, and read every stamp from the
   live clock (`grain-ww stamp`).
3. **Stand fast.** Run `witness_all` first. A red repairs before any new
   surface lands. When two consecutive wakes open on red, the loop rests until a
   steward speaks.
4. **Step once.** Take the front card. A card that waits on a steward passes the
   turn to the next ready card, and the wake says so. With the board clear, run
   the single-strand passes: fold any fact found on two pages into its home and
   point the copy at it.
5. **Prove.** Meet every gate the card names. A layout-only edit carries three
   proofs together: identical stripped binaries, identical code tokens, and
   identical print text.
6. **Commit.** Land one signed commit per movement. The subject reads
   `Sign: plain title` within 72 characters in all, for example
   `Aries: rewrap font5x7_math.rye to 80 columns`. The body names what landed
   and why, the sources, the gates with numbers, and the Rooms.
7. **Record and send.** Prepend a dated entry to the pulp board, confirm that
   the remote head is an ancestor of `HEAD`, and push fast-forward.
8. **Close the orbit.** On the closing sign, after the commit is pushed and
   GREEN, refresh the README metrics, read the Myofascia, and publish the seed
   under the steward's standing word.
9. **Recommend and rest.** End with `Recommend (Next Movement -- <Sign>):` that
   names the next high-leverage step, then re-arm the next wake about 90
   seconds ahead (60 seconds is the minimum).

## Gates That Travel With Every Movement

- `witness_all` reads GREEN before and after the step.
- `grain-ww preflight` reads GREEN: Myofascia grows by at most +0.001 and every
  source line fits 80 columns.
- `grain-ww stamp-ratchet` reads GREEN: living names carry stamps and plain
  words, with zero ascending serial numbers.
- Each new or changed page passes `grain-ww radiant-check` at 0.0% prose
  negation and stays within 80 columns of plain ASCII.
- Each claim wears its room: `Room: checkable` (a witness or count proves it
  today) or `Room: vision` (a plan).

## Standfast in Three Sizes

- **Wake Standfast** opens every wake: `witness_all` first, then the one step.
- **Day Standfast** names a stretch of days in a checkpoint row and closes when
  the named reds close.
- **Register Standfast** holds a standing rule across the whole tree, such as
  zero negation or at most 80 columns.

A fix closes by a witness on metal, and the ledger row names that witness.

## Boundaries of a Wake

- Stage changed files by name, and keep every commit scoped to its one step.
- Force-push and every seed publish outside the closing sign wait for the
  steward's word. Approval in one session leaves the next session to ask again.
- Private data, keys, and inputs stay inside the tree and out of every public
  page, message, and seed.
- Mark every claim `checkable` or `vision`, and name the source of every outside
  fact.

---

*May the wheel turn calmly, may each proof leave the next step plain, and may
every wake hand the tree on a little brighter.*
