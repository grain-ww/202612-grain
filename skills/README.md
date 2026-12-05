# Grain Skills -- Installable Craft for Agents

**Language:** EN
**Stamp:** `20261201.062101` (EST)
**Voice:** Kyri / Reya (Outreach, Teacher, Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the layout rules and commands below were
read from the sources named at the end on `20261201` and stand `checkable`; the
installs stay `vision` until the install check on the board reads GREEN)
**Front Doors:** [`../README.md`](../README.md) |
[`../LEXICON.md`](../LEXICON.md) | [`../llms.txt`](../llms.txt)

---

## What This Folder Is

A **skill** is a folder with a `SKILL.md` that teaches an agent one craft at the
moment it helps. Grain keeps its skills here, in one home, so Claude Code,
Gemini CLI, and the other agents that read the open Agent Skills format can load
the same text. Each skill is a compact twin of a page in the tree, and the page
keeps the full story.

---

## The First Lap

| Skill | Use it when | Twin of |
|---|---|---|
| [`grain-lexicon`](grain-lexicon/SKILL.md) | a coined word needs its plain meaning | `LEXICON.md` |
| [`grain-voice`](grain-voice/SKILL.md) | writing any page in Kyri or Reya | the `context/*_STYLE.md` pages |
| [`grain-tame`](grain-tame/SKILL.md) | writing or reviewing bounded code | `context/TAME_CORE.md` |
| [`grain-civic`](grain-civic/SKILL.md) | the writing touches money, incentives, or outcomes | `context/CIVIC_STYLE.md` |
| [`grain-silo`](grain-silo/SKILL.md) | studying outside work and composing it anew | `context/SILO_TECHNIQUE.md` |
| [`grain-outreach`](grain-outreach/SKILL.md) | writing to people outside the tree | `context/OUTREACH_STYLE.md` |
| [`grain-calfive-loop`](grain-calfive-loop/SKILL.md) | running one movement of the loop | the Calfive signs page and `context/STANDFAST.md` |

Each skill carries the working rules of its page, and the page keeps the full
story. The lexicon twin lists 47 terms, and each one is a row of `LEXICON.md`.
The [fourth hour](../docs-geode/tutorials/the-fourth-hour-parallel-agents-and-skills.md)
tutorial walks a first look at a skill, a board, and a read-only lane.

---

## Install

With the skills CLI of the open ecosystem (<https://skills.sh>):

```text
npx skills add grain-ww/202612-grain
```

The public seed carries this folder, and the line above is live. On
`20261201` the CLI at version 1.9.0 listed the seven skills from the seed
(`npx skills add grain-ww/202612-grain --list`), installed them as copies into
a scratch project, and listed them again, and each installed file matched the
seed byte for byte. The CLI finds the folder because `skills/` is a standard
place for it to look; the file `skills.sh.json` at the root names `./skills`
for catalogs that read the declaration, and the CLI reads the same folder
whether the declaration is present or absent. To pick one skill or one agent,
add `--skill <name>` or `-a claude-code`. The CLI sends anonymous install
counts to rank skills, and `DISABLE_TELEMETRY=1` turns that off.

A checkout of the work tree reads differently. Its root holds an operator door,
a `SKILL.md` of its own, and the CLI lists that one skill first and stops. Add
`--full-depth` to list the seven skills and the door. The door is `personal` in
`template-manifest.kyri`, so the public seed omits it and the plain line above
lists seven.

Claude Code reads project skills from `.claude/skills/<name>/SKILL.md`, and
Gemini CLI reads `.gemini/skills/` or `.agents/skills/`. A board card checks
that both tools follow symlinks from those folders to this one before the links
go live.

---

## How a Skill Reads

Each `SKILL.md` opens with YAML frontmatter and then plain Markdown:

- `name` matches the folder name, in lowercase letters, digits, and hyphens.
- `description` says what the skill does and when to use it, within 1,024
  characters.
- `license` names the license (`CC-BY-4.0` for the prose of this folder), and
  `metadata` carries four tags: `grain-voice` (`kyri-reya`, `reya`, or `kyri`),
  `grain-style` (the register), `grain-room` (`checkable`, `vision`, or
  `mixed`), and `grain-tame` (`bounded` marks a body under 500 lines of plain
  7-bit ASCII within 80 columns).
- The body stays under 500 lines, and longer detail lives in files one level
  below.
- Each description opens with one complete sentence that states what the skill
  does, and the lines after it say when to use the skill. The text avoids a
  colon followed by a space, so every YAML parser reads it as one plain value.
- Links inside a skill point to files within its own folder, and doors into the
  Grain tree appear as paths in backticks, so an installed copy stays whole.

The Rye checker [`skills_check.rye`](../modules/fusion/skills_check.rye) holds
these rules for every skill: name and folder agree, the length ceilings hold,
every path resolves in a root that the seed ships, and the lexicon terms match
their rows, once each, in both shapes of an entry (the separator carries the
meaning on its line, or ends the line with the meaning indented below). The
witness [`skills_witness.rish`](../tools/fusion/skills_witness.rish) proves
the checker on embedded text, reads the seven skills, and plants 22
violations in a pen, each refused by name, beside one lexicon row entered in
the second shape, read and counted (`Room: checkable`).

---

## Sources

Read on `20261201`:

- <https://skills.sh> and <https://skills.sh/docs/cli>
- <https://github.com/vercel-labs/skills> (README and `docs/creating-skills.md`)
- <https://agentskills.io/specification>

---

*May each skill open like a door in a garden wall, and may every visitor leave
with one more useful thing in hand.*
