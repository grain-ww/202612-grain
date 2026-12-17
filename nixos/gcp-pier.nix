# gcp-pier.nix -- composable Google Cloud Compute Engine pier target.
#
# Flake target `pier` composes shared configuration.nix with four single-
# stranded parts below nixos/parts/, inspired by SixOS / nix-infuse:
#   - ./parts/identity.nix       host name, steward account, SSH keys, sudo
#   - ./parts/gcp-hardware.nix   C3 NVMe boot disk, gVNIC, serial, metadata
#   - ./parts/housekeeping.nix   nix store auto-optimise, weekly GC, journal cap
#   - ./parts/gemini-runtime.nix Vertex AI ADC env & Gemini-first CLI tools
#
# Every part stays a pure public template infused from nixos/local.kyri
# (withheld from the public seed via template-manifest.kyri). The elder
# dallas-keeper target keeps configuration.nix alone, byte for byte unchanged.
# The steward runs every step that spends money or rebuilds the host.
{ ... }:
{
  imports = [
    ./parts/identity.nix
    ./parts/gcp-hardware.nix
    ./parts/housekeeping.nix
    ./parts/gemini-runtime.nix
  ];
}
