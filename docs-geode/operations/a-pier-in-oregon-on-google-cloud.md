# A Pier in Oregon on Google Cloud -- From First Light to a Living Terminal

**Language:** EN
**Stamp:** `20261205.092210` (EST)
**Voice:** Reya (Teacher + Gauge + Radiant Twilight)
**Style:** Teacher + Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the flake target `pier`, the staging,
the `infuse.sh` checks, the `tmux` commands, and every shell command below are
checkable against [`../../nixos/`](../../nixos/README.md); machine shapes,
carbon figures, and Google Cloud list prices are dated answers read on
`20261205` and held as vision until you read them again on your own day)

---

## Welcome to the Pier

Sit beside the keyboard for an unhurried hour. Together we will raise a
declarative NixOS pier in `us-west1` (The Dalles, Oregon), wire a keyless
service account for Vertex AI, give the host a plain SSH nickname and a
two-room `tmux` layout, seat your GPG signing key and aligned git branches,
harden `nixos/gcp-pier.nix`, and wake both your interactive Antigravity CLI
(`agy`) and your headless Gemini CLI fallback.

This page expands the four stages of
[`declared-nixos-pier.md`](declared-nixos-pier.md) for Google Cloud Compute
Engine, and ends right where
[`../tutorials/the-first-hour.md`](../tutorials/the-first-hour.md) begins:
a declared, signed, self-verifying pier answering calmly at twilight.

**The steward's acts.** Every act that spends money, opens a port, attaches
IAM roles, wipes a disk, or switches a live NixOS generation belongs to the
steward at their own keyboard. This guide marks each one with **Steward's
act**. An agent reads, drafts, stages, and verifies; the steward creates the
instance, runs the install, runs `bash nixos/rebuild-outer.sh` from the outer
shell, and authorizes every push.

**Template names for a clean public seed.** Because `docs-geode/` ships into
the public seed verbatim, this guide writes `<PROJECT_ID>`, `<HOST_NAME>`,
`<STEWARD_NAME>`, `<EXTERNAL_IP>`, `<ZONE>` (`us-west1-a`, `us-west1-b`, or
`us-west1-c`), and `<KEY_FINGERPRINT>` wherever your own names belong. The
flake target is always `pier` (shared `configuration.nix` plus
`nixos/gcp-pier.nix`). Your real values live in your private
`nixos/local.kyri`, which `template-manifest.kyri` withholds from the public
seed.

---

## Why Oregon, and the Myofascia Beneath the Metal

`Room: vision` -- grid figures read on `20261205` from the cited public
sources; re-read the yearly file each season.

Google Cloud's `us-west1` region sits in The Dalles, Oregon, along the
Columbia River. Google publishes hourly carbon-free energy share (CFE%) and
local grid carbon intensity for each region:

| Region (2025 data) | CFE% | Grid gCO2eq/kWh |
|---|---|---|
| `us-west1` (Oregon) | 83% | 97.85 |
| `us-central1` (Iowa) | 88% | 431.95 |
| `us-west2` (Los Angeles) | 66% | 149.91 |
| `us-east4` (N. Virginia) | 57% | 343.48 |

- **Sources:** <https://github.com/GoogleCloudPlatform/region-carbon-info>
  (`2025.csv` and `2024.csv`), linked from
  <https://cloud.google.com/sustainability/region-carbon>; the regions table at
  <https://docs.cloud.google.com/compute/docs/regions-zones> marks
  `us-west1-a`, `-b`, and `-c` **Low CO2**; and the Bonneville Power
  Administration 2025 fuel mix
  (<https://www.bpa.gov/-/media/Aep/power/fuel-mix/2025-bpa-fuel-mix.pdf>)
  reports 77.5% large hydro and 10.0% nuclear on the federal river system.
- **The honest claim:** `us-west1` carries the cleanest grid carbon intensity
  among United States Compute Engine regions in both 2024 (79.23) and 2025
  (97.85).

**Myofascia** is the tree's name for its living connective tissue (at entry to
this page, `.brix` reads **57.232** / 100.000). Choosing a region by its grid
ties the pier directly to the regenerative foundations held in
[The Water and the Work](../../foundations/20260825-171907_the-water-and-the-work.md),
[Lila and the Long Return](../../foundations/20261002-111449_lila-and-the-long-return.md),
and [civic ecology](../../libraries/civic-ecology/README.md).

---

## Worked Example: Live Pier Sizing and List Prices (`us-west1`)

`Room: vision` -- list prices read on `20261205` for `us-west1` (Oregon);
confirm exact figures in the Google Cloud Console pricing preview before
creating an instance.

Skip the GPU: model inference runs remotely, while the pier holds parallel
builds, `tmux` sessions, `ai-jail` sandboxes, Nix evaluations, and Zig/Rye
compiles. Size memory first, cores second.

Our verified reference pier runs **`c3-highmem-8`** in `us-west1-c`:
- **Compute:** 8 vCPUs (4 physical cores on C3), 64 GiB nominal RAM (62 GiB
  visible in `free -h`), gVNIC (`gve`) network interface, NVMe disk interface.
- **Boot disk:** 250 GiB **Hyperdisk Balanced** on `/dev/nvme0n1` provisioned
  at the free baseline of **3,000 IOPS** and **140 MiB/s** throughput.
- **Operating system:** NixOS 26.05 (`26.05.20260920.6d663c0`, Linux 6.18.52).

| Component (`us-west1` list rates, `20261205`) | Unit Rate (USD) | Monthly Estimate | Notes |
|---|---|---|---|
| Compute: `c3-highmem-8` (on-demand) | `$0.5292 / hr` | `$386.34 / mo` (730 h) | 1-yr CUD `~$243.40/mo`; 3-yr CUD `~$173.85/mo` |
| Storage: Hyperdisk Balanced (`250 GiB`) | `$0.08 / GiB-mo` | `$20.00 / mo` | `3,000 IOPS` and `140 MiB/s` included at `$0.00` |
| Excess Hyperdisk performance (optional) | `$0.005 / IOPS-mo`, `$0.04 / MiB/s-mo` | `$0.00 / mo` at baseline | Stay at `3,000 IOPS` / `140 MiB/s` for zero surcharge |
| Internet Ingress (inbound) | `$0.00 / GiB` | `$0.00 / mo` | Free on both Premium and Standard tiers |
| Internet Egress -- Premium Tier (default) | `$0.12 / GiB` (`0-1 TiB`) | usage-based | First `1 GiB/mo` free; `$0.11/GiB` (`1-10 TiB`) |
| Internet Egress -- Standard Tier (opt-in) | `$0.085 / GiB` (`0-10 TiB`) | usage-based | First `200 GiB/mo` free; regional peering |
| **Baseline Monthly Total (Compute + Disk)** | **combined** | **`~$406.34 / mo`** | Before egress and optional static external IPv4 |

External IPv4 addresses carry Google Cloud's separate hourly IP rental rate.
If you want tighter monthly spend on a single-captain pier, `c3-standard-8`
(8 vCPUs, 32 GiB RAM) uses the exact same `nixos/gcp-pier.nix` NVMe and gVNIC
closure.

---

## First Light: Provisioning the Pier, Service Account, SSH, and `tmux`

### 1. Create the Project, Budget, and Springboard VM

**Steward's act (spends money):** in the Google Cloud Console (or `gcloud`),
create `<PROJECT_ID>`, link billing, attach a budget alert, enable Compute
Engine and Vertex AI, and launch an Ubuntu 24.04 LTS x86_64 springboard VM:

| Console Tab | Verified Setting |
|---|---|
| Machine | Name `<HOST_NAME>`; region `us-west1`; zone `<ZONE>` (`us-west1-c`) |
| Machine | `c3-highmem-8`; CPU platform Automatic |
| Availability | Standard provisioning; Host maintenance Migrate; Automatic restart On |
| OS and storage | Ubuntu 24.04 LTS x86_64; Hyperdisk Balanced `250 GiB`, `3000` IOPS, `140` MiB/s |
| Data protection | Backups off (the OS lives in `nixos/`; the work lives in git) |
| Networking | HTTP/HTTPS unchecked; NIC `gVNIC`; reserve a static IP if you plan stops |
| Security | Secure Boot off (for NixOS `kexec` GRUB); vTPM and integrity monitoring on |
| VM access | Add your `ssh-ed25519 AAAA... <STEWARD_NAME>` public key |

Enable the serial console right away so you keep an out-of-band login door:

```sh
gcloud services enable compute.googleapis.com aiplatform.googleapis.com \
  --project <PROJECT_ID>
gcloud compute instances add-metadata <HOST_NAME> --zone <ZONE> \
  --project <PROJECT_ID> --metadata serial-port-enable=TRUE
```

### 2. Attach the Keyless Vertex AI Service Account

**Steward's act (IAM and VM restart):** create a dedicated service account
carrying `roles/aiplatform.user` and attach it with `cloud-platform` scope so
Application Default Credentials (ADC) arrive cleanly from the metadata server
with zero JSON key files on disk:

```sh
gcloud iam service-accounts create <HOST_NAME> --project <PROJECT_ID>
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member "serviceAccount:<HOST_NAME>@<PROJECT_ID>.iam.gserviceaccount.com" \
  --role roles/aiplatform.user
gcloud compute instances stop <HOST_NAME> --zone <ZONE> --project <PROJECT_ID>
gcloud compute instances set-service-account <HOST_NAME> --zone <ZONE> \
  --project <PROJECT_ID> \
  --service-account "<HOST_NAME>@<PROJECT_ID>.iam.gserviceaccount.com" \
  --scopes cloud-platform
gcloud compute instances start <HOST_NAME> --zone <ZONE> --project <PROJECT_ID>
```

### 3. Preflight Knock and NixOS Install via `nixos-anywhere`

From your workstation, verify passwordless bootstrap sudo, the NVMe boot
device, and the `gve` driver on the springboard:

```sh
ssh -i ~/.ssh/id_ed25519 <STEWARD_NAME>@<EXTERNAL_IP> \
  "sudo -n true && echo SUDO_OK && lsblk -d -o NAME,SIZE,MODEL && lspci -k | grep -A 2 -i ethernet"
```

Expect `SUDO_OK`, `nvme0n1`, and `Kernel driver in use: gve`.

Next, write your private `nixos/local.kyri` on your workstation (see the
declarative NixOS section below for all seven rows), stage an infused copy of
`nixos/` into `/tmp/grain-gcp-nixos`, verify zero `GRAIN_` placeholders remain,
and verify your exact SSH key body appears in `gcp-pier.nix`:

```sh
rm -rf /tmp/grain-gcp-nixos && mkdir /tmp/grain-gcp-nixos
cp nixos/flake.lock /tmp/grain-gcp-nixos/
for f in nixos/*.nix; do
  GRAIN_NIXOS_TEMPLATE="$f" sh nixos/infuse.sh > "/tmp/grain-gcp-nixos/$(basename "$f")"
done
grep -c GRAIN_ /tmp/grain-gcp-nixos/*.nix
grep -c "$(awk '{print $2}' ~/.ssh/id_ed25519.pub)" /tmp/grain-gcp-nixos/gcp-pier.nix
```

Every `GRAIN_` count reads `0`, and the key count reads `1`.

**Steward's act (wipes the springboard disk):** install NixOS 26.05 over SSH:

```sh
nix run github:nix-community/nixos-anywhere -- \
  --flake /tmp/grain-gcp-nixos#pier --build-on remote \
  --target-host <STEWARD_NAME>@<EXTERNAL_IP> -i ~/.ssh/id_ed25519
rm -rf /tmp/grain-gcp-nixos
ssh-keygen -R <EXTERNAL_IP>
```

### 4. Plain SSH Nickname (`ssh pier`) and Two-Window `tmux` Layout

Add a clean host block to `~/.ssh/config` on your workstation:

```text
Host pier
  HostName <EXTERNAL_IP>
  User <STEWARD_NAME>
  IdentityFile ~/.ssh/id_ed25519
  ServerAliveInterval 30
  ServerAliveCountMax 3
```

Connect with `ssh pier`, set your steward password right away (`sudo passwd
<STEWARD_NAME>`), and open your persistent two-window `tmux` session:

```sh
tmux new -s pier -n rishi
```

Create a second window (`Ctrl-b c`) and rename it `incense` (`Ctrl-b ,`):
- **`0:rishi`** -- the steward's outer host shell for `sudo`, `nixos-rebuild`,
  `tmux capture-pane`, `git push`, and out-of-band inspection.
- **`1:incense`** -- the collaborative agent room where `agy` runs.

Switch between rooms with `Ctrl-b 0` and `Ctrl-b 1`.

---

## Custody and Ground: GPG Signing, SSH Clone, and Branch Alignment

### 1. Seat Your Bench GPG Signing Key and Git Identity

Follow [`custody-enclosure-and-keys.md`](custody-enclosure-and-keys.md) to keep
your cold master key offline and seat a dedicated Ed25519 bench signing key on
the pier. Register its public half on your Git forge, then bind Git signing:

```sh
gpg --list-secret-keys --keyid-format=long
git config --global user.name "<GIT_USER>"
git config --global user.email "<GIT_EMAIL>"
git config --global user.signingkey <KEY_FINGERPRINT>
git config --global commit.gpgsign true
git config --global tag.gpgsign true
git config --global url."git@github.com:".insteadOf "https://github.com/"
```

### 2. Clone Over SSH and Align Branches With `--ff-only`

Place your GitHub SSH key in `~/.ssh/`, test `ssh -T git@github.com`, clone
the bench repository over SSH into `~/202612-grain`, and align `main` and
`gemini-4-neon` strictly by fast-forward:

```sh
git clone git@github.com:<FORGE_ORG>/202612-grain.git ~/202612-grain
cd ~/202612-grain
git remote -v
git fetch origin
git checkout -b main origin/main
git merge --ff-only claude-opus-5-5
git checkout -b gemini-4-neon origin/gemini-4-neon
git merge --ff-only claude-opus-5-5
git branch -vv
```

Leave the repository checked out on `gemini-4-neon`, and push only when the
steward gives the word.

---

## Declarative NixOS: Templates, `local.kyri`, Infusion, and Rebuild

### 1. What `nixos/gcp-pier.nix` Declares

[`../../nixos/gcp-pier.nix`](../../nixos/gcp-pier.nix) stays a clean,
public-safe template holding every Google Cloud host setting:
- C3 NVMe boot device (`/dev/nvme0n1`), `nvme` and `gve` initrd modules,
  Google metadata time server (`metadata.google.internal`), and serial console
  (`console=ttyS0,38400n8`).
- Weekly Nix garbage collection (`--delete-older-than 14d`), store
  auto-optimisation, and `journald` capped at `2G`.
- `security.sudo.wheelNeedsPassword = true;` once the steward's password is
  set.
- System packages: `pkgs.gemini-cli` and `pkgs.ripgrep`.
- System-wide templated Vertex AI environment variables:

```nix
  environment.variables = {
    GOOGLE_GENAI_USE_VERTEXAI = "true";
    GOOGLE_CLOUD_PROJECT = "GRAIN_VERTEX_PROJECT";
    GOOGLE_CLOUD_LOCATION = "GRAIN_VERTEX_LOCATION";
  };
```

### 2. Guard Every Placeholder in `nixos/rebuild-outer.sh`

[`../../nixos/rebuild-outer.sh`](../../nixos/rebuild-outer.sh) stages every
`.nix` file through `infuse.sh` into a temporary directory and halts before
any rebuild if a placeholder survives:

```sh
if grep -qE 'GRAIN_(HOST|STEWARD|VERTEX)_' "$STAGE"/*.nix; then
  echo "rebuild-outer: placeholders remain after infusion;" >&2
  echo "  write this pier's values into $REPO/local.kyri first" >&2
  exit 2
fi
```

It also inspects `passwd -S` whenever `wheelNeedsPassword` flips to `true`,
so a pier locks its sudo door only after your password is live.

### 3. Populate `nixos/local.kyri` and Keep the Seed Boundary Intact

Your `nixos/local.kyri` holds seven plain `KEY VALUE` rows:

```text
format nixos-local-v1
GRAIN_HOST_KEY_1 AAAA...first-key-body...
GRAIN_HOST_KEY_2 AAAA...second-key-body...
GRAIN_HOST_NAME <HOST_NAME>
GRAIN_STEWARD_NAME <STEWARD_NAME>
GRAIN_STEWARD_KEY AAAA...your-steward-key-body...
GRAIN_VERTEX_PROJECT <PROJECT_ID>
GRAIN_VERTEX_LOCATION global
```

In a private bench repository, `nixos/local.kyri` stays tracked inside the
private tree and withheld from the public seed by `sub_exclude
nixos/local.kyri` in `template-manifest.kyri`, keeping `withhold_rows` green
while preventing any personal name, project ID, or SSH key from entering the
public seed. On a clone of the public seed alone, write your own
`nixos/local.kyri` locally before staging.

### 4. Verify Infusion and Run the Outer Rebuild

Check that every template infuses cleanly to zero remaining `GRAIN_` tokens:

```sh
cd ~/202612-grain
for f in nixos/*.nix; do
  printf '%s -> %s\n' "$f" "$(GRAIN_NIXOS_TEMPLATE="$f" sh nixos/infuse.sh | grep -c GRAIN_ || true)"
done
```

Every line reads `0`. Now switch to **`0:rishi`** (`Ctrl-b 0`) outside any
sandbox and run the steward rebuild:

**Steward's act (switches live NixOS generation):**

```sh
cd ~/202612-grain && bash nixos/rebuild-outer.sh
```

Wait for the closing GREEN summary printing each tool version on PATH.

---

## Waking the Agents: `agy` Over SSH + `tmux` and Headless ADC Fallback

### 1. Primary Interactive Session: `agy` (`gemini-4-neon` High) Over SSH + `tmux`

Antigravity CLI (`agy`, `1.5.22` in `configuration.nix`) runs cleanly inside
**`1:incense`** (`Ctrl-b 1`) authenticated via Google AI Ultra OAuth. Because
terminal line-wrapping and clipboard paste over SSH can break long OAuth URLs
and authorization codes, use `tmux` itself as a byte-exact transport between
windows `0:rishi` and `1:incense`:

1. In **`1:incense`**, start `agy` and choose Google OAuth login so it prints
   its login URL and waits for the authorization code.
2. Switch to **`0:rishi`** (`Ctrl-b 0`) and capture the unwrapped URL cleanly
   with `-J` (join wrapped lines):

   ```sh
   tmux capture-pane -t 1 -p -J -S -50 | grep -oE 'https://accounts\.google\.com[^ ]+' | tail -n 1
   ```

3. Open that single intact URL in your local browser, sign in with your Google
   AI Ultra account, and copy the returned authorization code.
4. Still in **`0:rishi`**, deliver the literal code into `1:incense` using
   `send-keys -l` (literal mode, bypassing terminal paste mangling):

   ```sh
   tmux send-keys -t 1 -l '<PASTE_AUTH_CODE_HERE>' && tmux send-keys -t 1 Enter
   ```

5. Switch back to **`1:incense`** (`Ctrl-b 1`), select **`Gemini 4 Neon
   (High)`**, and your interactive terminal collaborator is live.

### 2. Headless Fallback: `gemini-cli@0.72.0` on Keyless Vertex AI ADC

When you want a fast, scriptable, non-interactive fallback using the VM's
attached service account (zero API keys on disk), your declarative
`environment.variables` (`GOOGLE_GENAI_USE_VERTEXAI=true`,
`GOOGLE_CLOUD_PROJECT=<PROJECT_ID>`, `GOOGLE_CLOUD_LOCATION=global`) already
configure Vertex AI ADC system-wide. Run `gemini-cli@0.72.0` targeting
`gemini-3.8-flash` directly:

```sh
npx -y @google/gemini-cli@0.72.0 -m gemini-3.8-flash -p "Reply with one word: ready."
```

Setting `GOOGLE_CLOUD_LOCATION=global` gives access to global Vertex AI model
endpoints while the Compute Engine metadata server supplies short-lived ADC
tokens automatically.

---

## Final Verification Ritual

Run this closing check in **`0:rishi`** after your rebuild and log in fresh
(or open a new `tmux` pane so the new `/etc/profile` variables load):

```sh
# 1. OS, hostname, disk, and virtualization truth
nixos-version && hostname && df -h /
ls -l /dev/kvm 2>/dev/null || echo "TCG emulation mode (KVM absent on host)"

# 2. Hardened sudo and SSH daemon truth
sudo -k && sudo true
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'

# 3. Tools and Vertex AI environment variables
command -v agy rg gemini mosh tmux git gpg
agy --version && rg --version | head -n 1
env | grep -E '^GOOGLE_(GENAI_USE_VERTEXAI|CLOUD_PROJECT|CLOUD_LOCATION)='

# 4. Infusion, git custody, and signing readiness
cd ~/202612-grain
for f in nixos/*.nix; do
  printf '%s -> %s\n' "$f" "$(GRAIN_NIXOS_TEMPLATE="$f" sh nixos/infuse.sh | grep -c GRAIN_ || true)"
done
git branch -vv && git config --global commit.gpgsign
gpg --list-secret-keys --keyid-format=long | head -n 5
```

Expect:
- `permitrootlogin no` and `passwordauthentication no` from `sshd -T`,
- `sudo -k && sudo true` prompting for your steward password,
- `agy`, `rg`, `gemini`, `mosh`, `tmux`, `git`, and `gpg` present on `PATH`,
- all three `GOOGLE_*` environment variables populated with your infused
  `<PROJECT_ID>` and `global`,
- `0` remaining `GRAIN_` placeholders across all `nixos/*.nix` templates,
- `gemini-4-neon` checked out cleanly with `commit.gpgsign = true`.

If `/dev/kvm` is absent on your cloud instance, QEMU RISC-V guests run calmly
in TCG emulation, which keeps every ring-0 witness green.

---

## Mosh and the Firewall Choice

`configuration.nix` enables `mosh` and opens UDP `60000-65535` on the NixOS
firewall. Google Cloud's VPC firewall admits SSH on TCP `22` by default; open
mosh only if you want roaming UDP sessions (**Steward's act**):

```sh
gcloud compute firewall-rules create grain-mosh --network default \
  --allow udp:60000-65535 --target-tags mosh --project <PROJECT_ID>
gcloud compute instances add-tags <HOST_NAME> --zone <ZONE> \
  --project <PROJECT_ID> --tags mosh
```

---

## Where to Walk Next

- [`../tutorials/the-first-hour.md`](../tutorials/the-first-hour.md) --
  bootstrapping the Rye toolchain (`tools/rye/fetch-toolchain.sh`) and running
  your first witness lap.
- [`declared-nixos-pier.md`](declared-nixos-pier.md) -- the four-stage
  declarative pier architecture.
- [`custody-enclosure-and-keys.md`](custody-enclosure-and-keys.md) -- cold
  master vs. bench GPG signing keys and sandbox custody.
- [`../../nixos/README.md`](../../nixos/README.md),
  [`../../nixos/flake.nix`](../../nixos/flake.nix), and
  [`../../nixos/gcp-pier.nix`](../../nixos/gcp-pier.nix) -- the living flake.

---

## Gratitude

Thank you to the NixOS, disko, and nixos-anywhere builders whose declarative
craft turns a blank cloud disk into a reproducible home in one command; to the
tmux, OpenSSH, and GnuPG maintainers whose quiet tools carry decades of
stewardship; to Google and the Bonneville Power Administration for publishing
open regional grid carbon and hydro figures; to the Columbia River for the
water beneath the wire; and to every steward who leaves the path plainer for
the next pair of hands.

*May your pier answer on the first knock, may every rebuild come back green,
and may the river keep the grid clean for many seasons.*
