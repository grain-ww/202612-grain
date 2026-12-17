# nixos/parts/gcp-hardware.nix -- Google Cloud Compute Engine C3 hardware layer.
#
# Isolated from host identity and agent runtime so the same single-stranded
# hardware closure composes cleanly on any C3 NVMe + gVNIC Compute Engine VM.
{ lib, ... }:
{
  # Google's metadata server keeps time for every Compute Engine guest.
  networking.timeServers = [ "metadata.google.internal" ];
  networking.extraHosts = ''
    169.254.169.254 metadata.google.internal metadata
  '';

  disko.devices.disk.main.device = lib.mkForce "/dev/nvme0n1";

  # C3 boots from NVMe and talks through gVNIC; the qemu-guest profile in the
  # shared configuration.nix brings the virtio drivers.
  boot.initrd.availableKernelModules = [ "nvme" "gve" ];

  # Serial port 1 is the Compute Engine serial console: boot output lands in
  # the serial log from the first boot. It opens as a login door once the
  # steward's password is set and serial-port-enable=TRUE is present in VM
  # metadata (gcloud compute connect-to-serial-port).
  boot.kernelParams = [ "console=ttyS0,38400n8" ];
}
