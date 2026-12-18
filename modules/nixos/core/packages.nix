{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git
    gnupg
    openssh
    nano
    wget
    gnumake
  ];

  xdg.mime.enable = true;
}
