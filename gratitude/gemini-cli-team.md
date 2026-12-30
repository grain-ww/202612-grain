# The Gemini CLI Team -- skills on demand, and a context file kept plain

**Language:** EN
**Stamp:** `20261201.062000` (EST)
**Voice:** Reya (Radiant, Outreach)
**Style:** Radiant (`0.0%` prose negation, verified by `grain-ww radiant-check`)
**Status:** Gratitude (`Room: checkable` -- each fact below was read from the
Gemini CLI documentation on `20261201`)

---

**Honors:** the team at Google that builds Gemini CLI and the contributors of
its open-source repository (Apache 2.0), who keep the documentation of skills
short, exact, and kind to a newcomer.

**Role for us:** Gemini sessions work beside Claude Code sessions in this tree.
They read [`GEMINI.md`](../GEMINI.md) and [`llms.txt`](../llms.txt), and they
load the skills of [`skills/`](../skills/README.md) from the folders that the
CLI watches. A separate gratitude page,
[`gemini-the-twins-and-the-frontier.md`](gemini-the-twins-and-the-frontier.md),
thanks the Gemini models and the shared name of the sign.

**What we carry**

- **Expertise on demand.** The documentation sets skills beside `GEMINI.md`:
  the context file gives persistent background for a workspace, and a skill
  gives expertise that loads when a task matches its description. Our tree
  follows the same split, a few plain files that always load and seven skills
  that load at the moment they help.
- **Four discovery tiers.** Built-in skills, extension skills, user skills in
  `~/.gemini/skills/` or `~/.agents/skills/`, and workspace skills in
  `.gemini/skills/` or `.agents/skills/` are read in that order of precedence.
  The `.agents/skills/` alias is the interoperable path that a shared folder
  can use across tools.
- **A consent step.** When a task matches, Gemini calls the `activate_skill`
  tool and shows the skill's name, its purpose, and the directory it will gain
  access to before the body loads. We keep every skill of ours readable at a
  glance for the person who is asked.
- **Management from the terminal.** `gemini skills install <git url>` takes a
  repository or a local directory, with `--path` for a subfolder and
  `--consent` for scripts, and `/skills list` shows what a session sees.
- **Progressive disclosure.** Only the name and the description load at
  first, which saves context for the work itself. Our descriptions open with
  what the skill does and then say when to use it.

**What we leave**

- **The product's inner workings.** We read the documentation and watch the
  behavior, and the counsel for Gemini sessions that this tree keeps in
- **A claim of review.** We write as users of this work and speak for
  ourselves.

**Sources (read on `20261201`):**

- <https://github.com/google-gemini/gemini-cli> (Apache 2.0), the page
  `docs/cli/skills.md`

---

*May every session that wakes in this tree find the right skill at the right
moment, and may every consent prompt read like an invitation.*
