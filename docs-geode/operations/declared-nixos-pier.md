# Standing Up a Declared NixOS Pier

**Language:** EN
**Stamp:** `20261205.063000` (EST)
**Voice:** Kyri
**Style:** Teacher & Gauge at Field
**Status:** Living (`Room: checkable` -- pairs with
[`../../nixos/`](../../nixos/); a newcomer's whole road to a Google Cloud
pier walks in
[`a-pier-in-oregon-on-google-cloud.md`](a-pier-in-oregon-on-google-cloud.md);
elder step-by-step logs preserved in `yonder/nixos-guide-old/`)

---

## 1. Why a Declared Pier Matters

On a traditional server, packages accumulate ad-hoc until nobody remembers
which kernel flag or library made a build pass. On a **NixOS pier**
([`../../nixos/`](../../nixos/)), the entire operating system -- user seats,
firewall rules, QEMU RISC-V targets, Wayland compositors, and GnuPG agent
sockets -- is declared as plain text in Git.

---

## 2. Four Clean Stages of Pier Bring-Up

1. **Declare Disk & Base Flake (`nixos/`):**
   Inspect `nixos/` for the declarative host closure. `flake.nix` seats two
   targets on one shared `configuration.nix` and `disk-config.nix`: `pier`,
   a Google Cloud Compute Engine host, which adds its own host module
   `gcp-pier.nix` (NVMe, gVNIC,
   serial console, its own steward account), and `dallas-keeper`, the
   house's elder VPS on `/dev/vda` with the `keeper` user (the shared
   configuration alone, staged for deletion). Each host shape
   keeps its differences in its own module, so the shared closure stays
   one.
   The `.nix` files are templates: personal values (host name, steward,
   keys) are placeholders that [`../../nixos/infuse.sh`](../../nixos/infuse.sh)
   fills from each steward's own `nixos/local.kyri`, which the seed
   withholds.
2. **First Steward & Root Hardening:**
   Disable password-based SSH authentication immediately; admit only the
   Ed25519 SSH public keys infused from your own `nixos/local.kyri`, close
   root's network door (`PermitRootLogin no`), and require explicit steward
   elevation. On a fresh `pier`, sudo opens at once for
   bootstrap; set the steward's password first, then flip
   `wheelNeedsPassword` and run `bash nixos/rebuild-outer.sh`, which refuses
   the switch while that password stays unset. Witness it with
   `sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'`.
3. **Bootstrap the Grain Language Spine Inside the Pier:**
   ```sh
   sh tools/rye/fetch-toolchain.sh
   cd languages/rye && ./bootstrap.sh && cd ../..
   mkdir -p languages/rishi/bin
   languages/rye/bin/rye build languages/rishi/src/main.rye -femit-bin=languages/rishi/bin/rishi
   ```
4. **Enable KVM / QEMU RISC-V Virtualization for Terrarium & Blazepod:**
   Ensure `qemu_kvm` / `qemu-system-riscv64` is present in the pier package
   set so [`../../blazepod/`](../../blazepod/README.md) (`tally-ram`
   `4 GiB+` and `tally-vn` NVMe/virtio rings) can run automated endurance
   witnesses on every push. A cloud guest holds `/dev/kvm` only when its
   instance offers nested virtualization: read `ls -l /dev/kvm` on the pier
   and record the answer. Where it is absent, QEMU guests run in TCG, and
   the KVM lane on that host stays `Room: vision`.

---

*Thank you to the NixOS and disko makers, whose declared machines make a
pier a sentence; may every pier rebuild cleanly from its own plain text.*
