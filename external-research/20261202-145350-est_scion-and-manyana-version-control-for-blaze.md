# Scion and Manyana -- Two Recent Version Control Designs, Read For Blaze

**Language:** EN
**Stamp:** `20261202.145350` (EST)
**Voice:** Kyri (Gauge + Radiant)
**Silo:** Clean-room external research -- zero copied code and zero imported
implementation. The facts below come from public pages, read on `20261202`, and
stand restated in our own words (a few short phrases keep their quotation
marks). Grain's own design is authored from first principles in the pulp
project that cites this note.
**Sources:** four pages, each opened and read for this note (the links stand in
[Sources](#sources)). The pages were read through a page-summary tool, so each
figure stands as that reading reported it; the search engine's own snippets
agreed with the reading on every figure marked *Stated* below, and a person who
wants a figure for a citation opens the page.
**Marks:** each claim carries one of three marks. *Stated* means a source says
it in its own words. *Derived* means arithmetic on stated figures, shown here.
*Inferred* means a reading that the sources leave open, marked so that nobody
mistakes it for a source's claim.
**Follows:**
[`date/20261115/20261115-052500_scion-mononoke-omnidiff-pkg-managers-and-ask-hn-synthesis.md`](date/20261115/20261115-052500_scion-mononoke-omnidiff-pkg-managers-and-ask-hn-synthesis.md)
(the first reading of the same two systems, whose adoptions this note
perpetuates and extends)
**Naming:** the steward asked about "Anthropic's latest version control system"
and named Manyana in the same breath. They are two systems by two different
authors. Scion is Anthropic's, described in an engineering post of `20261013`.
Manyana is Bram Cohen's, described in a post of `20260322`; Anthropic stands
outside it.

---

## What This Note Answers

One question: what do two recent version control designs teach a system that
already keeps a weave of lines, a content-addressed namespace, and a pure fold,
and that holds safety first, performance second, and the joy of the craft third
(TAME)? The answer feeds the pulp project `blaze-mantra-husk-language`. This
note reports the outside designs and marks the readings that touch Blaze; every
recommendation and decision stands in that project.

## Scion At Anthropic

Anthropic's engineering team published *Redesigning source control at Anthropic*
on `20261013` (updated `20261015` with the projects that inspired it). It
describes Scion, an in-house system that took over the company's monorepo from
git in five months. A team of seven built it, together with a review tool named
Antique and about half a dozen related systems.

**Why it exists.** *Stated:* merges to the monorepo rose from about 2,500 each
day in May 2026 to more than 30,000 each day by September 2026; the history of
the main branch is close to 100 GB, a compressed working copy passes 25 GB, and
continuous integration performs about 25 million checkouts each day. Git
mirrors and shallow, sparse clones helped for a time, and at peak the company
ran several hundred mirrors. The core observation is that git is decentralized
(every clone is a whole repository that works offline), while nearly every
client at this scale is an agent or a job that is online by definition.

**Design principles.** *Stated:*

| Principle | What it says |
|---|---|
| Always-online clients | the client fetches what it needs and holds a bounded cache |
| Client-server asymmetry | the server holds history, blame, commits, merges, and rebases |
| Source control as a service | queries answer through an API, so many jobs run on queries alone |
| Horizontal scale | the repository lives as pieces across the service, and packfiles are gone |
| Cheap, lock-free commits | a commit happens on the server, costs in proportion to the change, and refs are kept for main and release branches |
| Optional, sparse working copies | many jobs skip checkout, and a client fetches only what it reads |

**Data model.** *Stated:* the basic unit is a *changeset*, an entry in a
write-ahead log. A changeset lists the files that changed relative to its first
parent, each with a content-addressed pointer to a blob (a git commit points to
a tree instead). Derived data (blame, path history, commit-graph indexes) is
computed recursively from the values of the parents, so the team can add an
index, choose eager or lazy computation, and change internals while the
client stays the same.

**Serving.** *Stated:* servers answer metadata and content queries and act as
largely stateless caches over a database and cloud storage. The client `scn`
asks only for the trees and blobs it wants. Requests name immutable objects, so
any cache can answer them and transfers resume. Three tiers (a daemon on each
node, a regional cache, and the authoritative server) speak the same calls, and
the tiering is strictly enforced to isolate failures.

**Review and merging.** *Stated:* review happens in Antique, whose approval
rules can express semantic constraints (a change of comments only is separated
from a change of logic) and whose directory permissions protect sensitive code.
The team chose a different path from a global merge queue, which suits human
scale better than agent scale; the safeguard is automated testing after the merge and before the
deploy, and the model usually repairs a conflict faster than a person spots it.

**Figures reported.** *Stated:* about 200 times less CPU and memory than the
previous mirroring infrastructure; checkouts for CI and research about two
orders of magnitude faster (minutes fall to seconds); a 25% gain in CI CPU
capacity; a cache hit rate above 99% in each tier.

**Lessons the post names.** *Stated:* small teams can run large migrations
fast; engineers stay essential, and their main work becomes refusing
agent-written patterns that break system constraints and reading the intent of
a change in place of every line; heavy testing (hermetic simulation, fuzzing,
rate limiting) becomes practical; security can be built in from the first day
through fine-grained access control; human-scale workflows such as merge queues
and global locks need rethinking at agent scale.

**Where Scion fits.** *Stated:* the post says Scion serves very large
monorepos, needs code review, search, and CI migrated with it, and is
unsuitable as a replacement for git in general use; its internal tools are too
bespoke to offer, and the company shares ideas instead (server-side calls and sparse
protocols that git could adopt) and names Google's Piper and Meta's Sapling
(with its Mononoke server and Bonsai data model) as influences.

## Manyana By Bram Cohen

Bram Cohen's post *Manyana* (`20260322`) presents "a coherent vision for the
future of version control" built on conflict-free replicated data types. The
repository holds a design document and one program of about 470 lines of
Python that works on single files; the code is released into the public domain.
The post calls it a demo, a piece short of a full system.

**The structure.** *Stated:* the state of a file is a *weave*, one linear
structure holding every line the file has ever held, with metadata for each
line. The design document names three pieces of metadata: a *depth* (the tree
of insertions), an *anchor direction* (inserted above or below a neighbor), and
a *generation count* that rises with each add and delete cycle (odd means the
line stands, even means it is gone, and on a merge the higher count wins). The
size of the weave is linear in the number of lines that ever existed.

**The laws.** *Stated:* a merge takes two states and returns one, in a single
linear pass, with a common ancestor unneeded and the commit graph left unwalked. A merge
always succeeds and its result is the same in every order of merging. The
order of two lines, once chosen, is permanent for every later merge, and two
blocks inserted at one place stay whole, one before the other (a deterministic
tie-break picks which block comes first).

**Conflicts as information.** *Stated:* a conflict is flagged when concurrent
edits sit "too near" each other (adjacent, or separated only by blank lines),
and the merge goes on. A conflict region names what each side did (for
example, a block deleted on the left and a line added on the right) in place of
two anonymous blobs. A region that holds only deletions passes unflagged by
default, which the design document calls a judgment call and a future switch.

**Rebase, squash, cherry-pick, undo.** *Stated:* the design keeps history and
adds an advisory *primary ancestor* to the commit graph, so a rebased or
squashed line of work can be followed as one clean chain while the full history
stays available. Cherry-picking works best by selecting a range of history and
carrying its lines, with the anchoring lines outside the range present at
generation zero (structurally there, invisible). Local undo is best made as an
undo on a branch and merged back (a "de-undo"), since an undo that rewrites
history returns when the unrewritten branch merges. The demo leaves cherry-picking and
undo for later.

**Diff is permanent.** *Stated:* the interpretation of an edit is fixed when it
is committed, so the diff step "must be very well tested and audited"; the demo
uses a library diff and recommends a stronger algorithm (git's histogram diff)
for real use.

**History and blame.** *Stated:* the demo leaves both for later; the design document
says attaching commit identifiers to the graph would add them directly.

## What The Tree Already Took

The note of `20261115` (linked above) read the same Scion post beside Meta's
Mononoke and Manyana, and named four adoptions for Blaze: changesets as bounded
write-ahead entries, derived indices as pure folds over the parents, views in
bounded RAM that skip the working copy, and compare-and-swap movement of refs
with conflicts held as typed values. It set aside the cloud-only client and the
habit of merging first and repairing later. One piece of that reading stands as
code, `modules/blaze/virtual_weave.rye` (228 lines: sixteen RAM branches,
changesets with content digests, promoted refs, typed conflict beads), and the
submodule row `gratitude/manyana` in `.gitmodules` names Bram Cohen's
repository (the directory itself is absent from this tree). Today's reading
keeps those adoptions and adds the ideas in the third column below.

## Where Each Touches Blaze (Inferred)

These readings are marked *Inferred*; each becomes a card or an RFC row in the
pulp project before it becomes code.

| Outside idea | Blaze today (see the audit page of the project) | The question it opens |
|---|---|---|
| Generation count, odd stands and even is gone | the weave names a line by position and site and uses the same parity law | settled; the two designs agree, so the proofs of one inform the other |
| An anchor direction (a line goes above or below its neighbor) | an insert follows the kept line it anchors on, so a head insert lands second (the page `no-anchor-names-the-head` weighs three doors) | whether a direction on the anchor stands as a fourth door beside the sentinel of door C |
| A conflict region names what each side did | `annotate` marks every line in one of five readings | whether `annotate` should also group near edits into regions, with a named, bounded rule for "near" |
| A region of deletions only passes unflagged | a default left open for Blaze | which default Blaze holds, and a switch that says so |
| Primary ancestor for rebase and squash | the commit chain is linear with one weave for each tracked path | an advisory pointer that keeps history whole and gives tools a clean chain |
| Cherry-pick by a range with zero-generation anchors | generation zero already means "unseen" | a bounded `pick` that carries a range |
| Undo as a de-undo merge | an undo verb is open | an inverse apply that merges, in place of a rewrite |
| The diff is permanent and must be audited | `diff.rye` holds an LCS diff with witnesses | golden vectors for the diff, and a read of the histogram diff |
| Derived data computed from the parents (blame, path history) | `annotate` is one such reading | a small set of derived readings, each a pure fold with a bounded cache |
| Bounded client cache, immutable requests, one set of calls in every tier | recall answers by digest over sealed datagrams | a tier plan that matches device, regional pier, and authority |
| Semantic review classes (comments only versus logic) | sweeps here are proven by identical binaries and comment-only proofs | a change class recorded as a fact by the commit |
| Merging by testing after the merge, with a cheap revert | reds first and the full witness run guard each movement | a cheap programmatic revert as a verb |

**What stays outside.** *Inferred:* Scion serves an always-online fleet from a
central service with a cloud database behind it. Grain keeps keys in the hands
of each citizen, lets a device forget, and works offline, so Blaze stays
peer-to-peer and the central server stays outside the design. The post itself
offers ideas in place of a product, and this note takes them in that spirit.

## Sources

- Anthropic Engineering, *Redesigning source control at Anthropic* (published
  `20261013`, updated `20261015`):
  [anthropic.com/engineering/redesigning-source-control](https://www.anthropic.com/engineering/redesigning-source-control)
- Bram Cohen, *Manyana* (`20260322`):
  [bramcohen.com/p/manyana](https://bramcohen.com/p/manyana)
- The repository and design document of Manyana (public domain):
  [github.com/bramcohen/manyana](https://github.com/bramcohen/manyana)
- Simon Willison, a short note and an interactive explainer of the demo
  (`20260322`):
  [simonwillison.net/2026/Mar/22/manyana](https://simonwillison.net/2026/Mar/22/manyana)

---

*May every merge keep faith with both hands, and may each outside teacher be
thanked by name.*
