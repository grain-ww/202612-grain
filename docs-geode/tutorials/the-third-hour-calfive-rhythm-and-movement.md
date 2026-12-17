# `004` -- The Third Hour: Calfive Rhythm and Your First Movement

**Nav:** [<- Previous: `003` The Second Hour](003-the-second-hour-remotes-clock-and-cadence.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `005` The Fourth Hour ->](005-the-fourth-hour-parallel-agents-and-skills.md)

**Language:** EN
**Stamp:** `20261205.121223` (EST)
**Voice:** Kyri
**Style:** Teacher at the Door setting, with Radiant warmth
**Status:** Living (`Room: checkable` -- every command verified
against `grain-ww round-load` and `witness_all` on metal)

---

## In This Guide

- [Welcome Back](#welcome-back)
- [Step 1 -- Read Your Position](#step-1----read-your-position)
- [Step 2 -- The Fifteen Signs and Their Questions](#step-2----the-fifteen-signs-and-their-questions)
- [Step 3 -- Your First Movement](#step-3----your-first-movement)
- [Step 4 -- The Rota Compass in Practice](#step-4----the-rota-compass-in-practice)
- [Step 5 -- Connecting Calfive to Your Daily Work](#step-5----connecting-calfive-to-your-daily-work)
- [What You Have Learned](#what-you-have-learned)
- [Going Deeper](#going-deeper)

---

## Welcome Back

You have already cloned the tree, built Rye and Rishi, and run
your first witnesses (the first hour). You have configured your
remotes, set your clock, and learned the seed cadence (the second
hour). Now you are ready for the rhythm that holds all of Grain's
long craft together.

**Calfive** (*Calendar of Fives*) is Grain's natural pacemaker.
It answers a question every builder of large things eventually
asks: *how do I keep working steadily for years without rushing
or stalling?*

The answer is a 15-step cycle that repeats at every scale.

---

## Step 1 -- Read Your Position

Open your terminal at the Grain root and run:

```sh
grain-ww round-load
```

This prints your current position in the 15-sign wheel. The
position comes from one honest measurement -- the number of
commits on your branch:

```
position = (commit_count - 1) % 15 + 1
```

A **commit** is one completed breath of honest craft. Fifteen
breaths complete one **orbit**. Five orbits complete one **quest**.
The cycle multiplies by five at each ring:

| Ring | Commits | Plain Meaning |
|---|---|---|
| Orbit | 15 | One walk through all 15 signs |
| Quest | 75 | Five complete orbits |
| Journey | 375 | One enduring product arc |
| Equinox | 1,875 | One turning of the seasonal wheel |
| Chapter | 9,375 | The binding horizon |

You do not need to remember these numbers. The wheel turns
beneath you. You only need to know which sign you are standing
on today, and what question that sign asks.

The reading also places your commit in the sky and counts down to the next
Linengrow capstone; the
[architecture page](../architecture/calfive-fifteen-signs-and-torus-synthesis.md)
tells how.

---

## Step 2 -- The Fifteen Signs and Their Questions

Each sign carries an **element** and a **question**. The
question is not rhetorical -- it guides what you work on during
that movement.

| Sign | Element | Question |
|---|---|---|
| **Aries** | Fire | What is the smallest thing that runs today? |
| **Taurus** | Earth | What bounds need tending? |
| **Gemini** | Air | Can I explain this in one sentence? |
| **Cancer** | Water | Is the newcomer welcomed and sheltered? |
| **Leo** | Fire | Do the books balance in plain sight? |
| **Virgo** | Earth | What needs measuring and pruning? |
| **Libra** | Air | Do welcome and refusal answer each other? |
| **Scorpio** | Water | Are transitions loyal and secrets forgotten? |
| **Sagittarius** | Fire | Can this code become a living lesson? |
| **Capricorn** | Earth | Will the structure endure ten years? |
| **Aquarius** | Air | Does the network serve without a gatekeeper? |
| **Pisces** | Water | Is the scaffolding dissolved and the seed clean? |
| **sky** (13) | Aether | Why does this work exist? |
| **sky** (14) | Aether | Can two opposites compress into one? |
| **the fund** (15) | Aether | Carry the harvest forward and return. |

The five **elements** cycle in this order: Fire, Earth, Air,
Water, Aether. Each element appears three times across the fifteen
signs -- once in each **mode** (Cardinal, Fixed, Dual).

---

## Step 3 -- Your First Movement

A **movement** is one complete working cycle. Here is what one
looks like, step by step:

### 3a. Orient

Run `grain-ww round-load` to find your sign and element. Read the
sign's question. For example, if you are on **Cancer** (Water),
the question is: *Is the newcomer welcomed and sheltered?*

### 3b. Audit

Run the **rota compass** -- the five elemental questions against
your current work:

- **Aether:** Is every module serving its declared purpose?
- **Air:** Are all stamps chronological? Zero ascending serials?
- **Fire:** TAME bounds present? `>= 2` invariants per function?
- **Water:** Is the voice warm and clear? 7-bit ASCII?
- **Earth:** Do witnesses pass? Is the tree conserved?

The sign's element tells you which question deserves the most
attention this movement. Cancer (Water) focuses on hospitality
and care. Virgo (Earth) focuses on measurement and pruning.

### 3c. Work

Fix the highest-leverage improvement your audit found. One
focused change is better than three scattered ones.

### 3d. Witness

Run `witness_all` to verify your change on metal:

```sh
languages/rishi/bin/rishi run tools/witness_all.rish
```

The witnesses refuse to print `GREEN` until every welcome path
and refusal path behaves exactly as promised. If you see `GREEN`,
your work is verified.

### 3e. Advance the Sundial

The **Myofascia** reading advances `+0.001` with each completed
movement. This is the living connective health of the repository.
The source of truth lives in
[`modules/sundial/sundial.rye`](../../modules/sundial/sundial.rye).

### 3f. Commit

Write a commit message that opens with the sign name, then a plain title:

```sh
git commit -m "Cancer: rewrap region_stats.rye to 80 columns"
```

The commit subject opens with the **sign name** and a colon, then a title
of at most 72 characters that says what changed -- no movement
numbers, no counters. The position lives in the measurement
(`git rev-list --count HEAD`), not in the name, and the body says what
landed and why.

### 3g. Recommend

After every movement, print a recommendation for the next one:

```
Recommend (Next: Leo 5/15 -- Fire):
  The books should balance in plain sight.
  Highest leverage: audit Dimeroll sum(nets)==0 conservation.
```

This keeps the work flowing. The next builder (or the next
cycle of your autonomous loop) picks up exactly where you
left off.

---

## Step 4 -- The Rota Compass in Practice

The rota compass is five `grep` commands and one witness run.
Here is a quick version you can run any time:

```sh
# Aether: purpose check
grep -r "Room: vision" docs-geode/ --include="*.md" | wc -l

# Air: naming check
git ls-files | grep -E '_v[0-9]+\.' | head -5

# Fire: invariant density
grep -rc "// invariant" modules/ --include="*.rye" | \
  awk -F: '{s+=$2}END{print "invariants:", s}'

# Water: column width check
grep -rn '.\{81\}' modules/ --include="*.rye" | head -5

# Earth: witness check
languages/rishi/bin/rishi run tools/witness_all.rish
```

---

## Step 5 -- Connecting Calfive to Your Daily Work

Calfive is not a schedule you follow -- it is a rhythm you hear.
You do not plan which sign to work under. You commit, and the
commit count places you on the wheel. The sign's question
gently steers your attention toward what matters most in that
moment.

Over time, every element receives equal care. Fire movements
sharpen the spark. Earth movements tend the bounds. Air movements
clarify the voice. Water movements shelter the newcomer. Aether
movements ask why any of it exists at all.

The rhythm holds because it is built from honest measurement --
one commit, one position, one question. No forecasting. No sprint
planning. Just the wheel turning beneath steady hands.

---

## What You Have Learned

1. **Calfive** is Grain's 15-sign pacemaker, built from multiples
   of five (`15 - 75 - 375 - 1,875 - 9,375`).
2. Each sign carries an **element** and a **question** that guides
   the movement's work.
3. A **movement** follows: orient, audit, work, witness, advance,
   commit, recommend.
4. The **rota compass** runs five elemental questions against the
   codebase.
5. The rhythm holds through honest measurement, not planning.

---

## Going Deeper

- **[Architecture: Calfive, the Fifteen Signs, and the Bounded
  Torus](../architecture/calfive-fifteen-signs-and-torus-synthesis.md)**
  -- the full sign table with modes, elements, and the Vortex/Torus
  synthesis
- **[`modules/sundial/calfive_wheel.rye`](../../modules/sundial/calfive_wheel.rye)**
  -- the executable Calfive wheel
- **[`modules/flare/husk/husk_movement_stack.rye`](../../modules/flare/husk/husk_movement_stack.rye)**
  -- the Husk movement stack that tracks work at every scale

---

**Nav:** [<- Previous: `003` The Second Hour](003-the-second-hour-remotes-clock-and-cadence.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `005` The Fourth Hour ->](005-the-fourth-hour-parallel-agents-and-skills.md)

*The wheel turns. You are already standing on a sign. Read its
question, do the work it asks, and trust the rhythm to carry you
forward.*
