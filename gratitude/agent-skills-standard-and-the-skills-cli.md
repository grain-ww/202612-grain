# The Agent Skills Standard and the skills CLI -- a door any agent can open

**Language:** EN
**Stamp:** `20261201.062000` (EST)
**Voice:** Reya (Radiant, Outreach)
**Style:** Radiant (`0.0%` prose negation, verified by `grain-ww radiant-check`)
**Status:** Gratitude (`Room: checkable` -- each fact below was read from the
pages under Sources, and the install was run on metal on `20261201`)

---

**Honors:** the people who wrote the Agent Skills format, which Anthropic
developed first and released as an open standard; the maintainers who keep its
specification and its example skills open to every client; and the team at
Vercel Labs that built the `skills` command and the skills.sh directory.

**Role for us:** [`skills/`](../skills/README.md) holds seven skills in this
format, `npx skills add grain-ww/202612-grain` installs them, and
[`modules/fusion/skills_check.rye`](../modules/fusion/skills_check.rye) holds
each one to the limits of the specification.

**What we carry**

- **A skill is a folder and one file.** The format asks for a `SKILL.md` with a
  `name` and a `description`, and leaves scripts, references, and assets
  optional. Our checker holds the limits that the specification names: a name
  of 1 to 64 lowercase letters, digits, and single hyphens that matches the
  folder, a description within 1,024 characters, and a body under 500 lines.
- **Three stages of disclosure.** Discovery loads only the name and the
  description, activation reads the whole `SKILL.md`, and execution follows
  it. Each of our skills opens its description with one sentence that says what
  the skill does and a second that says when to reach for it, so the first
  stage carries the whole decision.
- **One folder for many tools.** The same text installs into Claude Code and
  into the clients that read `.agents/skills/`. On `20261201` we ran the CLI at
  version 1.9.0 in a scratch directory: it listed seven skills from the public
  seed, installed them as copies, and listed them again, and each installed
  file matched the seed's file byte for byte.
- **A listing that leaves the disk as it was.** `npx skills add <source>
  --list` shows what a repository offers before anything lands on disk, and
  `--full-depth` searches below a root `SKILL.md`.
- **Plain words about telemetry.** The CLI says that it collects anonymous
  usage and names `DISABLE_TELEMETRY=1` as the switch. We ran every test with
  the switch on, so our checks left the directory's ranking to the people who
  choose to install.
- **A frank discovery rule.** When the root of a repository holds its own
  `SKILL.md`, the CLI lists that skill first and stops unless asked for
  `--full-depth`. Reading that rule taught us to keep the root door of our work
  tree out of the seed, so the seven skills stand in plain view there.

**What we leave**

- **The standard's text.** We link the specification and write only our own
  words in our own tags: the `metadata` keys that begin `grain-` (voice, style,
  room, tame, stamp), which the format leaves open to every author.
- **The ranking.** A skill climbs the directory when people choose to install
  it, and we leave that choice to them.
- **A claim of review.** We write as users of this work and speak for
  ourselves.

**Sources (read on `20261201`):**

- <https://agentskills.io/specification> and <https://agentskills.io>
  (code under Apache 2.0, documentation under CC-BY-4.0)
- <https://github.com/vercel-labs/skills> (MIT, copyright Vercel, Inc.) and
  <https://skills.sh>
- the CLI itself, version 1.9.0 from the npm registry, run with
  `DISABLE_TELEMETRY=1` in a scratch directory

---

*May every skill open like a door in a garden wall, and may the hands that
built the wall find their thanks at the gate.*
