# `005` -- The Fourth Hour: Parallel Agents, Skills, and Your First Lane

**Nav:** [<- Previous: `004` The Third Hour](004-the-third-hour-calfive-rhythm-and-movement.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `006` Choosing Model, Forge, Host, & Bytes ->](006-choosing-a-model-a-forge-a-host-and-a-place-for-bytes.md)

**Language:** EN
**Stamp:** `20261205.121223` (EST)
**Voice:** Kyri / Reya (Teacher)
**Style:** Teacher at the Door setting, with Radiant warmth and Gauge numbers
(`0.0%` prose negation, verified by `grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the skills, the practice board, and every
command below read `checkable` on metal as of `20261201`; lanes, leases, and
seals stay `vision` until the loop module's witness reads GREEN)
**Follows:**
[`004-the-third-hour-calfive-rhythm-and-movement.md`](004-the-third-hour-calfive-rhythm-and-movement.md)

---

## In This Guide

- [Welcome Back](#welcome-back)
- [Meet a Skill](#meet-a-skill)
- [See Why Skills Stay Light](#see-why-skills-stay-light)
- [Check a Skill by Eye](#check-a-skill-by-eye)
- [Bring a Skill to Your Agent](#bring-a-skill-to-your-agent)
- [Read a Board Like a Captain](#read-a-board-like-a-captain)
- [Take Your First Lane](#take-your-first-lane)
- [Let the Captain Seal](#let-the-captain-seal)
- [Welcome Gemini Beside Claude](#welcome-gemini-beside-claude)
- [Hold Steady When a Gate Reads Red](#hold-steady-when-a-gate-reads-red)
- [What You Have Learned](#what-you-have-learned)
- [Going Deeper](#going-deeper)

---

## Welcome Back

You have cloned the tree and run the first witnesses (the first hour), set your
remotes and your clock (the second hour), and walked one movement around the
Calfive wheel (the third hour). Today the garden gains more gardeners.

You will open a skill, read a board the way a captain reads it, and rehearse a
**lane**: one agent's line of work, kept calm beside the others. Every step
opens with something you can run or read, and each new word arrives one at a
time in plain speech.

---

## Meet a Skill

Open a terminal at the Grain root and list the skills folder:

```sh
ls skills
```

Seven folders appear beside a `README.md` door. A **skill** is a folder with a
`SKILL.md` file that teaches an agent one craft at the moment it helps: the
vocabulary, the voices, bounded code, civic design, clean-room study, outreach,
and the Calfive loop. Read the head of one:

```sh
sed -n 1,9p skills/grain-tame/SKILL.md
```

```text
---
name: grain-tame
description: Guides bounded, deterministic, readable code the TAME way.
  Use when writing or reviewing code in Rye, Glow, Rishi, Brix, Husk, Kyri, or
  any language that needs fixed capacities, explicit bit widths, paired
  invariants, and witnesses that prove both the welcome path and the refusal
  path.
license: CC-BY-4.0
metadata:
  grain-voice: kyri-reya
```

Three parts matter. The `name` matches its folder. The `description` opens with
one complete sentence that says what the skill does, and the lines after it say
when to use the skill. The `metadata` block carries Grain's tags (`grain-voice`,
`grain-style`, `grain-room`, `grain-tame`, and a stamp measured from the clock),
so a catalog can filter by voice and room.

---

## See Why Skills Stay Light

An agent reads each skill's name and description first, which costs a few lines,
and loads the full body only when your task matches. That habit is called
**progressive disclosure**, and it keeps every session calm. Count the bodies:

```sh
wc -l skills/*/SKILL.md
```

As of `20261201` the seven bodies run from 88 to 202 lines, and the Agent
Skills specification asks for fewer than 500. Longer detail lives in files one
level below a `SKILL.md`. Each skill is a **twin** of a page in the tree: the
skill carries the working rules, and the page keeps the full story, so every
fact keeps one home.

---

## Check a Skill by Eye

A healthy skill answers five questions, and each question has a command.

1. **Do the name and the folder agree?** The first lines of
   `skills/grain-tame/SKILL.md` above read `name: grain-tame`, and the folder
   reads `grain-tame`.
2. **Does every line fit 80 columns?**

   ```sh
   awk 'length > 80' skills/*/SKILL.md | wc -l
   ```

   The count reads `0`.
3. **Do the words stay affirmative?**

   ```sh
   grain-ww radiant-check skills/grain-lexicon/SKILL.md
   ```

   The reading is `GREEN: radiant_zero_neg_check -- 1 files at 0.0% negation.`
4. **Does the body stay under 500 lines?** The `wc -l` counts above answer it.
5. **Does each path in backticks exist?** Pick one and list it:

   ```sh
   ls context/TAME_CORE.md
   ```

A Rye witness will carry these five checks inside `witness_all` in a later lap
(`Room: vision`). Until then the five commands above are the gate.

---

## Bring a Skill to Your Agent

Claude Code reads project skills from `.claude/skills/<name>/SKILL.md`, and
Gemini CLI reads `.gemini/skills/` or `.agents/skills/` (documentation read on
`20261201`). Try one in a scratch project beside the tree, so the tree stays
whole:

```sh
mkdir -p ../skill-garden/.claude/skills
cp -r skills/grain-voice ../skill-garden/.claude/skills/
ls ../skill-garden/.claude/skills/grain-voice
```

The last command lists `SKILL.md`. Open your agent inside `skill-garden` and ask
for a short thank-you note; the agent can load `grain-voice` when your request
matches its description. The same skills install from the public seed with
`npx skills add grain-ww/202612-grain` once a publish carries them. Both loads
wait on the install check of the board, so they read `Room: vision` today.

---

## Read a Board Like a Captain

A **board** is a checklist, and its **front card** is the last unchecked line.
Build a tiny practice board outside the tree and ask Husk to read it:

```sh
mkdir -p ../lane-practice
echo '- [ ] **[Tidy the glossary]** Write one plain sentence for one word.' \
  > ../lane-practice/CHECKLIST.md
echo '- [ ] **[Add a link]** Link one page to its home.' \
  >> ../lane-practice/CHECKLIST.md
grain-ww husk ../lane-practice/CHECKLIST.md
```

```text
Husk Stack [15 75 375 1875 9375] (CHECKLIST.md):
  Movements done : 0 (orbits=0, step=0/15, quest=0/75)
  Front of stack : **[Add a link]** Link one page to its home.
```

The stack counts finished movements and names the front card. Flip a finished
card to `- [x]`, and the front moves to the next unchecked line. A calm reader
finds the next step in one glance.

---

## Take Your First Lane

A **lane** takes one card, owns a few files, works in its own place, proves its
gates, and hands back a short **brief**. The protocol is `Room: vision`: the
loop module will prove it with a witness, and until then the captain follows it
by hand. The git steps below run today.

**Choose the front card.** From your practice board, that card reads *Add a
link*.

**Claim your paths.** Write down the card, the files the lane will write, and
the time you give it (120 minutes is the planned lease). Each file belongs to
exactly one lane, because two agents editing one file overwrite each other.
This first lane reads and reports, so it owns zero files.

**Work in your own place.** A **worktree** is a second working folder for the
same repository on its own branch, so the captain's folder stays whole while the
lane works:

```sh
git worktree add ../lane-practice-tree -b lane/practice
git worktree list
```

```text
/home/you/grain               <hash> [your-branch]
/home/you/lane-practice-tree  <hash> [lane/practice]
```

**Prove as you go.** Inside `../lane-practice-tree`, read one page of the tree
and find one place where a link to its home would help. A worktree holds source
files, and the built tools stand in the captain's folder, so run the gate that
the card names from the tree root. Here the gate is the Radiant check on the
page you read:

```sh
grain-ww radiant-check \
  docs-geode/tutorials/the-fourth-hour-parallel-agents-and-skills.md
```

**Deliver a brief.** Write a short dated page beside your practice board that
names the card, the paths touched, the gates with their readings, the sources,
and the Room of each claim. Give it a stamp from `grain-ww stamp` and a plain
title, for example `20261201-091500-est_add-a-link-brief.md`.

**Release the lane.** Return to the tree and retire the worktree:

```sh
git worktree remove ../lane-practice-tree
git branch -D lane/practice
```

A read-only lane teaches the whole shape at zero risk. A later lane can change
files, and the captain seals its work.

---

## Let the Captain Seal

The **captain** reads each brief, runs the closing `witness_all`, and **seals**
finished lanes into the tree in stamp order, one signed commit per lane, with
the lane's contribution named in the commit body. Practice the captain's
reading on your own brief: does it name the card, the paths, the gates, the
sources, and the Room? A brief that answers all five seals cleanly.

---

## Welcome Gemini Beside Claude

Many hands can include different agents. The documentation read on `20261201`
says Gemini CLI loads [`GEMINI.md`](../../GEMINI.md) first, then the five
elemental rule cards in [`.gemini/rules/`](../../.gemini/rules/README.md), and
then loads skills on demand through `activate_skill`. Claude Code reads its own
constitution when it enters the tree and loads the same skills from
`.claude/skills/`. A long context suits cross-reading many pages, auditing links
and figures, and drafting lessons from a measured baseline, so the captain
hands each lane the work that fits its agent. Every lane writes the same kind
of brief, so a human steward reads one ledger.

---

## Hold Steady When a Gate Reads Red

Gates sometimes read red, and the calm answer is **Standfast**: repair the red
first, keep new work waiting, and let a witness on metal read GREEN before the
lane moves on. [`STANDFAST.md`](../../context/STANDFAST.md) names the three
sizes (wake, day, and register) and the four words (red, ratchet, BOOKED, and
OPEN). When two consecutive wakes open on red, the loop rests until a steward
speaks.

---

## What You Have Learned

1. A **skill** is a folder with a `SKILL.md`, loaded on demand and kept light by
   progressive disclosure.
2. Five commands check a skill: name and folder, 80 columns, Radiant words, body
   length, and paths.
3. A **board** names its front card at the last unchecked line, and
   `grain-ww husk` reads it.
4. A **lane** takes one card, owns its paths, works in a worktree, proves its
   gates, and hands back a brief.
5. The **captain** seals lanes in stamp order after the closing `witness_all`.
6. **Standfast** repairs a red before any new surface lands.

---

## Going Deeper

- **[Skills door](../../skills/README.md)** -- the seven skills, the install
  lines, and the tags
- **[The lexicon twin](../../skills/grain-lexicon/SKILL.md)** -- 47 terms, one
  plain sentence and one door each
- **[Standfast](../../context/STANDFAST.md)** -- the postures and the four words
- **[The third hour](004-the-third-hour-calfive-rhythm-and-movement.md)** -- the
  Calfive wheel and your first movement
- **[Vantage Terminal](../../modules/vantage/terminal/README.md)** -- the
  planned calm text page where a steward on a pier or a validator reads the
  wheel, the witnesses, and the seed cache

---

**Nav:** [<- Previous: `004` The Third Hour](004-the-third-hour-calfive-rhythm-and-movement.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `006` Choosing Model, Forge, Host, & Bytes ->](006-choosing-a-model-a-forge-a-host-and-a-place-for-bytes.md)

*May many hands share the garden, may every lane find clear ground, and may each
brief land whole.*
