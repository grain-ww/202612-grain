# Urbit Ranks, the Sponsor Chain, and the Address Space -- External Research

**Language:** EN
**Stamp:** `20261201.105517` (EST)
**Voice:** Kyri (Gauge + Radiant)
**Silo:** Clean-room external research -- zero copied code and zero imported
implementation. The facts below come from public documentation, read on
`20261201`, and stand restated in our own words. Grain's own geometry is
authored from first principles in the pulp project that cites this note.
**Sources:** four pages of the project that publishes the system, each opened
and read for this note (the links stand in [Sources](#sources)).
**Marks:** each claim carries one of three marks. *Stated* means a source says
it in its own words. *Derived* means arithmetic on stated figures, shown here.
*Inferred* means a reading that the sources leave open, marked so that nobody
mistakes it for a source's claim.

---

## What This Note Answers

One question: how does a public naming system arrange identities into ranks,
and what holds one rank to the next? The answer feeds the sky of five ranks
that Grain's council topology is growing into (the RFC in the pulp project
`sky-ranks-375-topology-and-linengrow-capstone`). This note reports the outside
model and leaves every recommendation and decision to the RFC.

## The Five Ranks

The system names five ranks by the width of the number that identifies a ship.
A wider number means a larger space and a longer pronounceable name.

| Rank | Bits | Numbers in the space | Syllables in a name | Stated role |
|---|---|---|---|---|
| Galaxy | 8 | 256 | 1 | a router; the first addresses of the space |
| Star | 16 | 65,536 | 2 | a router |
| Planet | 32 | 4,294,967,296 | 4 | a human identity |
| Moon | 64 | 18,446,744,073,709,551,616 | 8 | a device that belongs to a planet |
| Comet | 128 | about 3.4 x 10^38 | 16 | a bot or a one-off identity |

*Stated* by the identity overview page (bits, syllables, examples, and the
sentence "Overall, there are 5 tiers in the hierarchy of Urbit address space").
The counts in the third column are *derived* as two to the power of the bit
width, which is how the page writes them. The roles in the fifth column are
*stated* by the address-space article.

## One Number Space, Nested Ranges

The ranks share one number line. The lesson on the identity registry says that
the galaxies "span the first 2^8 addresses", the stars span "the remaining
addresses to 2^16", and the planets fill the rest of the 32-bit range. Each
rank therefore owns a *disjoint* slice of the line: the 256 lowest numbers are
galaxies, the next 65,280 are stars (65,536 minus 256), and the next
4,294,901,760 are planets (4,294,967,296 minus 65,536).

*Stated* for the slice boundaries and for 65,280 stars and 4,294,901,760
planets (the lesson prints these subtractions). The slices are disjoint, so in
that system a number reads as exactly one rank.

## The Sponsor Chain

A ship below the top rank has a **sponsor** that is a pure function of its
number, read from the low bits.

- A star's sponsor is its number modulo 2^8 (a galaxy).
- A planet's sponsor is its number modulo 2^16 (a star or a galaxy).
- A moon's sponsor is its number modulo 2^32 (a planet): the lesson puts it as
  "dividing a moon's address by 2^32 and taking the remainder yields the
  address of the sponsor".

*Stated* by the lesson in each line. The address-space article says the same in
words: each planet or star "is launched by its parent, the star or galaxy whose
number is its bottom half", and "the parent of ~mun and all galaxies is ~zod,
0" (the article's root).

Two fan-out figures follow from the slices, and the project's own article
states both: "256 Urbit galaxies, each able to spawn 255 stars for a total of
65,280 potential stars", and "each star, in turn, can spawn 65,535 planets".
*Stated.* Each sponsor owns the ships whose low bits equal its own number, and
the high bits count its children (255 is 2^8 minus one, and 65,535 is 2^16
minus one, because the child with zero high bits would be the sponsor itself).

## Moons and Comets Stand Apart

Moons and comets sit outside the sponsorship chain of planets and stars.

- **Moons are tethered.** The article says a moon depends on its parent planet,
  which has to sign the moon's key updates, and the lesson gives each planet
  2^32 moons. *Stated.*
- **Comets are open.** The article says "anyone can launch a comet", and a
  comet's address derives from a hash of its public key. The lesson adds that a
  comet is sponsored by a star, so a comet joins the chain at the star rank.
  *Stated*, with one open point: the two pages describe the comet's
  sponsorship in different words, and this note records both and leaves the choice open.

## What a Sponsor Is For

The identity overview says the sponsorship hierarchy "enables reputational
filtering against malicious network participants". The article adds the
operational side: a star or galaxy acting as sponsor helps route packets for
children that sit behind firewalls, and a sponsor that stops serving its
children can be replaced when a new sponsor of the same rank adopts them.
*Stated.* The article also notes that a ship that hands over its sponsorship
migrates to a new sponsor, so the sponsor of a ship can change after launch
while the launching rule (the bottom bits) stays fixed. *Stated* by the article
on migration between stars.

## Names Follow Numbers

A ship's pronounceable name is a fixed encoding of its number into syllables,
so the name is a way to read the number aloud and to type it. Examples in the
sources: `~zod` (a galaxy), `~sarlev` (a star), `~sampel-palnet` (a planet).
*Stated.* The names of the lower ranks are shorter because the numbers are
smaller; the syllable counts in the table above follow the bit widths
(*derived*: one syllable carries eight bits).

## What This Note Leaves Open

- The sources describe the ranks as disjoint slices. They leave open whether a
  rank may wear the role of a lower one, so a design in which a galaxy is also a
  star would depart from the model. *Inferred* (the pages leave the point
  open).
- The sources describe comets as open to anyone who can generate a key. A
  design that wants a bounded, sponsored fifth rank would depart there too.
- Adoption (a sponsor handing children to another) answers a failure that the
  sources treat as real; whether a closed, calendar-bound sky needs it is a
  design question, outside what a source can answer.

## What We Take

The principles, in our words and over our own mechanism. A rank is a width of
number. A sponsor is a function of the number, so nobody needs a registry to
find a parent. Fan-outs are fixed and countable, so the whole space has an
exact size. A top rank (the galaxies) lacks a sponsor. The lowest rank is bounded
only by its width. Grain keeps the legibility of the idea and builds a
different shape: five ranks whose sizes are the periods of the Calfive wheel,
every rank nested inside the one above it, and a fifth rank that a moon issues
and that stays inside the count.

## Sources

Opened and read on `20261201`:

- Urbit ID overview (bits, counts, syllables, examples, the sentence on five
  tiers and on reputational filtering): <https://urbit.org/overview/urbit-explained/urbit-id>
- The Urbit Address Space, an article (classes by bit length, the parent rule
  by bottom half, moons as dependants, comets as open): <https://urbit.org/blog/the-urbit-address-space>
- Hoon School lesson on the identity registry (slice boundaries, sponsor by
  modulus, 255 stars per galaxy, 2^32 moons per planet): <https://docs.urbit.org/build-on-urbit/hoon-school/c-azimuth>
- The Missing Middle, an article (256 galaxies, 255 stars each, 65,535 planets
  per star, migration between sponsors): <https://urbit.org/blog/the-missing-middle>

Our own thanks for the model stand in [`../gratitude/Urbit.md`](../gratitude/Urbit.md).

---

*May a name be a number said aloud, and may every parent be found by reading.*
