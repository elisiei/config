{ ... }:
{
  imports = [
    ./hardware.nix

    ../../modules/nixos/core/boot.nix
    ../../modules/nixos/core/nix.nix
    ../../modules/nixos/core/network.nix
    ../../modules/nixos/core/locale.nix
    ../../modules/nixos/core/security.nix
    ../../modules/nixos/core/packages.nix

    ../../modules/nixos/users.nix
    ../../modules/nixos/desktop/mangowm.nix
    ../../modules/nixos/desktop/fonts.nix
    ../../modules/nixos/desktop/apps/fuzzel.nix
    ../../modules/nixos/desktop/apps/pavucontrol.nix
    ../../modules/nixos/desktop/apps/sonora.nix
    ../../modules/nixos/desktop/apps/librewolf.nix
    ../../modules/nixos/desktop/apps/theme.nix
    ../../modules/nixos/desktop/stylix.nix
    ../../modules/nixos/hardware/gpu.nix
    ../../modules/nixos/hardware/mouse.nix
    ../../modules/nixos/hardware/hdd.nix
  ];

  networking.hostName = "nixos";
  system.stateVersion = "26.11";
}
