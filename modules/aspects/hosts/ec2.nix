{
  den.aspects.ec2.systemManager =
    { pkgs, ... }:
    {
      nixpkgs.hostPlatform = "x86_64-linux";

      # The instance store: fast, but blank after every stop. Formatted when
      # it has no filesystem, then mounted.
      systemd.services.scratch = {
        description = "Instance store at /scratch";
        wantedBy = [ "system-manager.target" ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        path = [
          pkgs.coreutils
          pkgs.e2fsprogs
          pkgs.util-linux
        ];
        script = ''
          disk=$(readlink -f /dev/disk/by-id/nvme-Amazon_EC2_NVMe_Instance_Storage_* | sort -u | head -n1)
          [ -b "$disk" ] || exit 0
          mountpoint -q /scratch && exit 0
          blkid "$disk" >/dev/null || mkfs.ext4 -q -L scratch "$disk"
          mkdir -p /scratch
          mount "$disk" /scratch
          chown ubuntu:ubuntu /scratch
        '';
      };
    };
}
