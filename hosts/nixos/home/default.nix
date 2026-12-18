{ inputs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./yambar
    ./programs/git.nix
    ./programs/gpg.nix
    ./programs/ssh.nix
    ./programs/direnv.nix
    ./programs/fish.nix
    ./programs/nixvim.nix
    ./programs/librewolf.nix
    ./programs/btop.nix
    ./programs/foot.nix
    ./programs/fuzzel.nix
    ./programs/mango.nix
    ./programs/dev.nix
    ./programs/screenshot.nix
    ./programs/unfetch.nix
    ./programs/cbonsai.nix
    ./programs/pipes.nix
  ];

  home.username = "elisiei";
  home.homeDirectory = "/home/elisiei";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
