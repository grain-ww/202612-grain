# nixos/parts/housekeeping.nix -- 24/7 pier storage and journal bounds.
#
# Keeps the Nix store and systemd journal inside fixed disk bounds so an
# always-on Calfive loop pier maintains healthy free space above the 3,072 MiB
# lap disk floor (modules/fusion/lap_disk_floor.rye).
{ ... }:
{
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  services.journald.extraConfig = ''
    SystemMaxUse=2G
  '';
}
