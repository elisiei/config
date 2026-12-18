{ ... }:
{
  fileSystems."/mnt/hdd" = {
    device = "/dev/disk/by-uuid/740817ef-5765-4c8a-a314-8b1a8034332c";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-systemd.device-timeout=5s" ];
  };
}
