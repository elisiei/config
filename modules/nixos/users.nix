{ pkgs, ... }:
{
  programs.fish.enable = true;

  users.users.elisiei = {
    isNormalUser = true;
    description = "elisiei yehorov";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = [ ];
  };
}
