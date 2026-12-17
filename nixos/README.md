# NixOS & Cross-Distro `grain-ww` Packaging

**Language:** EN
**Stamp:** `20261205.130100` (EST)
**Voice:** Kyri / Reya / Ace
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- declarative NixOS pier closures,
composable `nixos/parts/` modules infused from `local.kyri`, and universal
`grain-ww` packaging recipes across five package managers)
**Front Doors:** [`../README.md`](../README.md) |
[`../LEXICON.md`](../LEXICON.md) | [`../MAP.md`](../MAP.md) |
[`../SOURCE.md`](../SOURCE.md)

---

## Single-Stranded Sameness & SixOS / `infuse.nix` Design Note

Our pier declaration follows **single-stranded sameness** (each concern lives
in one pure public template, infused at stage time by `nixos/infuse.sh` from
each steward's private `nixos/local.kyri`) and draws composable inspiration
from **SixOS** (`s6` supervision + `infuse.nix` deep overrides):

- **Why composable `nixos/parts/*.nix` modules stand here:** Separating host
  identity (`parts/identity.nix`), GCP C3 hardware (`parts/gcp-hardware.nix`),
  24/7 storage bounds (`parts/housekeeping.nix`), and Gemini-first agent
  runtime (`parts/gemini-runtime.nix`) lets each concern be audited, infused,
  and reused cleanly across piers while `gcp-pier.nix` stays a 22-line
  composition door and `dallas-keeper` stays byte-for-byte unchanged.
- **Why this pier keeps NixOS 26.05 + `systemd` on Google Cloud today:**
  `nixos-anywhere` + `disko` + Compute Engine gVNIC/NVMe images ship first-class
  NixOS 26.05 modules; replacing `systemd` with `s6` on a live cloud VM awaits
  dedicated bare-metal Ring-0 / Blazepod milestones (`Room: vision`), while
  Grain's own declarative infuser lives at `languages/brix/` and `nixos/infuse.sh`.

---

## Room Map

| Path | Responsibility |
|---|---|
| **[`grain-ww-packaging/README.md`](grain-ww-packaging/README.md)** | Five-distro packaging recipes (`brew`, `nix`, `apt`, `pacman`, `apk`) installing the universal `grain-ww` CLI from verified pins |
| **`flake.nix` & `flake.lock`** | Reproducible Nix flake inputs and locked revision pins for Grain pier builds |
| **`configuration.nix` & `disk-config.nix`** | Shared declarative NixOS workstation and pier base closure |
| **[`gcp-pier.nix`](gcp-pier.nix)** | Composable Google Cloud Compute Engine pier door importing `nixos/parts/*.nix`; `flake.nix` seats it as `pier` beside elder `dallas-keeper`; full guide at [`../docs-geode/operations/a-pier-in-oregon-on-google-cloud.md`](../docs-geode/operations/a-pier-in-oregon-on-google-cloud.md) |
| **`parts/identity.nix`** | Host name, steward user, dual SSH authorized keys (`GRAIN_STEWARD_KEY`, `GRAIN_STEWARD_ECDSA_KEY`), and sudo password requirement |
| **`parts/gcp-hardware.nix`** | Compute Engine C3 NVMe boot disk (`/dev/nvme0n1`), `gve` NIC driver, serial console (`ttyS0`), and metadata time servers |
| **`parts/housekeeping.nix`** | Automatic Nix store optimisation, weekly GC (`14d`), and `2G` journald cap guarding the `3,072 MiB` lap disk floor |
| **`parts/gemini-runtime.nix`** | Gemini-first runtime (`agy` primary in `1:incense`, `pkgs.gemini-cli` headless ADC fallback, `pkgs.ripgrep`, Vertex AI project/location) |
| **[`local.template.kyri`](local.template.kyri)** | Public template listing all eight `GRAIN_*` infusion keys; copy to private `nixos/local.kyri` (withheld from the public seed via `template-manifest.kyri`) |
| **`infuse.sh` & `rebuild-outer.sh`** | Template infusion and steward-only outer-shell rebuild helpers (`rebuild-outer.sh` stages and infuses `*.nix` and `parts/*.nix`, refusing any remaining placeholder) |

---

*May every declarative closure reproduce cleanly across desks and package
managers alike.*
