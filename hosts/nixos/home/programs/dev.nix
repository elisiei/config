{ config, ... }:
{
  home.file."dev".source = config.lib.file.mkOutOfStoreSymlink "/mnt/hdd/dev";
}
