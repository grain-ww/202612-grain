# nixos/parts/identity.nix -- host identity, steward account, and SSH keys.
#
# Single-stranded template part infused from nixos/local.kyri (withheld from
# the public seed via template-manifest.kyri). Every placeholder stays visible
# in the repository while live host credentials live solely in local.kyri.
{ lib, ... }:
{
  networking.hostName = lib.mkForce "GRAIN_HOST_NAME";

  users.users.keeper.enable = false;
  users.users."GRAIN_STEWARD_NAME" = {
    isNormalUser = true;
    description = "first steward of this pier";
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 GRAIN_STEWARD_KEY GRAIN_STEWARD_NAME"
      "ecdsa-sha2-nistp256 GRAIN_STEWARD_ECDSA_KEY GRAIN_STEWARD_NAME"
    ];
  };

  # The steward's password is set, so wheel sudo requires a password.
  security.sudo.wheelNeedsPassword = true;
}
