# The Claude Code Team -- skills, subagents, and a loop that wakes itself

**Language:** EN
**Stamp:** `20261201.062000` (EST)
**Voice:** Reya (Radiant, Outreach)
**Style:** Radiant (`0.0%` prose negation, verified by `grain-ww radiant-check`)
**Status:** Gratitude (`Room: checkable` -- the skills facts were read from the
documentation on `20261201`; the platform defaults are carried from the design
page of the loop module, which read them the same day)

---

**Honors:** the team at Anthropic that builds Claude Code, and the writers of
its documentation, which is plain enough that a design can stand on it.

**Role for us:** Claude Code is the first runtime of this tree. Each movement
of the Calfive loop runs in a Claude Code session, and its next wake comes from
the bundled `/loop` skill. The lane fold of
[`modules/loop/`](../modules/loop/README.md) takes its bounds from the platform
defaults that the documentation names.

**What we carry**

- **Skills in the open format.** The documentation says that Claude Code
  skills follow the Agent Skills open standard and extend it with controls such
  as `disable-model-invocation`. Project skills load from
  `.claude/skills/<name>/SKILL.md`, and our [`skills/`](../skills/README.md)
  folder is written for that door.
- **The loop as a skill.** `/loop` is one of the bundled skills, beside
  `/code-review`, `/debug`, and others. It re-enters a prompt on a cadence or
  paces itself, and every wake of this tree has come through it.
- **Commands that grew into skills.** The documentation records that custom
  commands merged into skills, so one folder with one `SKILL.md` serves a
  slash command and an automatic skill alike. We keep one text for both uses.
- **Subagents and worktrees.** A subagent definition names its tools and its
  model and can take its own worktree, which gives each lane its own ground.
  The fold of `modules/loop/` keeps the same promise by owned path: two live
  leases always own different paths.
- **Defaults that a design can lean on.** The documentation names how deep
  subagents nest (three layers), how many run at once (twenty), and how large a
  team can start (three to five). `modules/loop/README.md` cites these as the
  first values of its bounds table, and its witness pins them.
- **An index for agents.** Each documentation page opens by pointing at an
  index file that lists every page, a courtesy that shaped our own
  [`llms.txt`](../llms.txt).

**What we leave**

- **The product's inner workings.** We read the documentation and watch the
  behavior, and this tree keeps its own rules in its own files.
- **A claim of review.** We write as users of this work and speak for
  ourselves.

**Sources (read on `20261201`):**

- <https://code.claude.com/docs/en/skills> (the open-standard note, the
  project and personal skill folders, the bundled skills)
- <https://code.claude.com/docs/en/sub-agents>,
  <https://code.claude.com/docs/en/agent-teams>, and
  <https://code.claude.com/docs/en/common-workflows> (the platform defaults
  that the design page of the loop module carried forward)

---

*May a loop that wakes itself always find the work calm, bounded, and glad to
be done.*
