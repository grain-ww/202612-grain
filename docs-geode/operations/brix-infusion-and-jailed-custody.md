# Brix Infusion, Husk Ceilings, and Jailed Custody

**Language:** EN
**Stamp:** `20261205.105629` (EST)
**Voice:** Reya (Teacher + Gauge + Radiant Twilight)
**Style:** Teacher + Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- every template path, tool command,
flag, and refusal name below stands verified on metal against
[`../../languages/brix/`](../../languages/brix/README.md),
[`../../modules/flare/husk/`](../../modules/flare/husk/README.md), and
[`../../context/templates/`](../../context/templates/PIER_SPECS.template.brix))
**Door:** [`README.md`](README.md) | **Companion:**
[`a-pier-in-oregon-on-google-cloud.md`](a-pier-in-oregon-on-google-cloud.md)

---

## Welcome at Dusk

Once your pier stands online, three quiet practices keep a sovereign workspace
clean across every wake and every public seed projection:

1. **Brix template infusion** keeps public defaults in tracked templates while
   your live machine values sit in gitignored `*.local.brix` overlays.
2. **Husk page ceilings** keep every generated Markdown page inside declared
   depth, literal-row, and byte bounds (`BytesExceeded`) ahead of every write.
3. **Jailed custody with `ai-jail 3.7.1`** lets an agent sign commits and push
   through a dedicated deploy key inside `--private-home --network` while your
   outer home directory stays sealed.

Every real identifier in this guide uses template placeholders (`<PROJECT_ID>`,
`<HOST_NAME>`, `<STEWARD_NAME>`, `<YOUR_ORG>/<YOUR_REPO>`, `<KEY_ID>`) so the
page ships safely into public seeds verbatim.

---

## 1. Privacy-Preserving Brix Infusion

Public repositories need reproducible structure, while every working pier holds
machine-specific hostnames, regions, disks, and billing figures. Grain resolves
that split through a two-file Brix cascade:

- **Tracked public base:**
  [`../../context/templates/PIER_SPECS.template.brix`](../../context/templates/PIER_SPECS.template.brix)
  declares every key with safe public defaults (`<HOST_NAME>`, `<ZONE>`,
  `<PROJECT_ID>`).
- **Gitignored private overlay:** `PIER_SPECS.local.brix` at your repository
  root overrides only the keys that belong to your pier. Root `.gitignore`
  ignores `*.local.brix` and `*.local.kyri` automatically so private hardware
  details stay out of commits and public seeds.

### Copy, Fill, and Merge

```sh
cp context/templates/PIER_SPECS.template.brix PIER_SPECS.local.brix
# Edit PIER_SPECS.local.brix with your real host, zone, vCPU, RAM, and disk.

sh tools/fixtures/r/rye_build.sh languages/brix/infuse.rye \
  -femit-bin=tools/.build/brix_infuse

tools/.build/brix_infuse merge \
  context/templates/PIER_SPECS.template.brix \
  PIER_SPECS.local.brix
```

`brix_infuse` merges the local overlay over the public base in bounded static
memory, returning the exact composed Brix view for your pier while keeping the
tracked template pure.

### Scoped Radiant Gate Exclusions

Living documentation in Grain holds `0.0%` prose negation under
`tools/.build/radiant_zero_neg_check`. When a workspace holds private scratch
drafts or verbatim external notes that stay outside that sweep, copy
[`../../context/templates/RADIANT_IGNORE.template.kyri`](../../context/templates/RADIANT_IGNORE.template.kyri)
to a gitignored `RADIANT_IGNORE.local.kyri` at the root and list each excluded
path explicitly.

---

## 2. Husk Page Rows and Byte Ceilings

Generated pages in `husk-records-v1` declare their templates, destinations, and
hard static ceilings right inside their source header:

```text
format husk-records-v1
page shelf_table.husk TABLE.md depth 2 literal 1 bytes 686
page shelf_list.husk LIST.md depth 3 bytes 461
```

Each `page` row carries three independent guards enforced by
[`../../modules/flare/husk/husk_records.rye`](../../modules/flare/husk/husk_records.rye)
and
[`../../modules/flare/husk/husk_pages.rye`](../../modules/flare/husk/husk_pages.rye):

| Field | Bound | Named Refusal |
|---|---|---|
| `depth N` | `0..=8` explicit frame stack | `DepthExceeded` |
| `literal M` | `0..=512` hand-written record-shaped rows | `LiteralRowsRose` |
| `bytes B` | `1..=65536` rendered output bytes (optional) | `BytesExceeded` (or `BadDecl` out of range) |

Both `grain-ww brix pages check SOURCE [ROOT]` and `grain-ww brix pages build
SOURCE [ROOT]` render every page into static buffers ahead of writing a single
byte. If any page renders even one byte past `bytes B`, both verbs exit `1`
with `REFUSED BytesExceeded <path> writes <N> bytes, past the <B> its page
states` and leave disk untouched.

Verify the full fixture and refusal suite on your pier:

```sh
languages/rishi/bin/rishi run tools/fusion/husk_pages_witness.rish
```

---

## 3. Sovereign Custody Inside `ai-jail 3.7.1`

Running an autonomous coding agent inside `ai-jail 3.7.1 --private-home
--network` isolates the agent from your outer `$HOME` while giving it read and
write access to the project repository. Two small repo-local directories
(both gitignored) let the jailed agent push to a single repository and sign
commits cleanly on NixOS:

### A. Repo-Local SSH Deploy Key (`.ssh/`)

On NixOS, `/etc/ssh/ssh_config` includes root-owned systemd drop-ins that
OpenSSH rejects inside a user namespace (`Bad owner or permissions`). Bypass
that cleanly with a repo-local, gitignored `.ssh/` holding only a single
repository-scoped deploy key:

```sh
mkdir -p .ssh && chmod 700 .ssh
ssh-keygen -t ed25519 -C "pier-deploy-key" -f .ssh/id_ed25519_deploy -N ""
chmod 600 .ssh/id_ed25519_deploy

cat <<'EOF' > .ssh/config
Host github.com
  HostName github.com
  User git
  IdentityFile /home/<STEWARD_NAME>/202612-grain/.ssh/id_ed25519_deploy
  IdentitiesOnly yes
  StrictHostKeyChecking accept-new
  UserKnownHostsFile /home/<STEWARD_NAME>/202612-grain/.ssh/known_hosts
EOF
chmod 600 .ssh/config

git config --local core.sshCommand \
  "ssh -F /home/<STEWARD_NAME>/202612-grain/.ssh/config"
```

Register `.ssh/id_ed25519_deploy.pub` as a write-enabled deploy key on
`<YOUR_ORG>/<YOUR_REPO>`. The outer host retains every other SSH key.

### B. Repo-Local Classic GPG Keyring (`.gnupg-rye/`)

GnuPG's modern `keyboxd` daemon binds a host-PID socket lock that stalls inside
a fresh PID namespace. Export your dedicated bench signing key into a classic
`pubring.kbx` keyring inside a gitignored `.gnupg-rye/` directory (omitting
`use-keyboxd`):

```sh
mkdir -p .gnupg-rye && chmod 700 .gnupg-rye
gpg --export-secret-keys <KEY_ID> | \
  GNUPGHOME="$PWD/.gnupg-rye" gpg --batch --import
```

### C. Verify Both Paths Inside the Jail

```sh
ai-jail --private-home --network -- sh -c '
  ssh -F "$PWD/.ssh/config" -T git@github.com || true
  mkdir -p /tmp/gpg-run && chmod 700 /tmp/gpg-run
  printf "jail-sign-check\n" | \
    XDG_RUNTIME_DIR=/tmp/gpg-run GNUPGHOME="$PWD/.gnupg-rye" \
    gpg --batch --yes --clearsign >/dev/null && echo "IN_JAIL_GPG=GREEN"
'
```

Both the SSH handshake and detached/clearsign verification succeed inside the
unprivileged bubblewrap sandbox while your outer `$HOME` stays closed.

---

## 4. Twilight Glance in `tmux`

From any `tmux` pane, inspect both Vantage Terminal panels in one shot while
keeping your shell in cooked mode:

```sh
tools/.build/terminal_wheel show
tools/.build/terminal_gates --once
```

`terminal_gates --once` prints the 16x60 ANSI-colored pier telemetry grid and
returns cleanly to your shell prompt.

---

*Kirtan:*
*Keep the template open to the morning road,*
*Keep the private overlay beneath its quiet load.*
*Lock the outer house and hand the bench its own small key,*
*And every signed commit walks clean toward the sea.*
