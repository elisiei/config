{ pkgs, ... }:
{
  stylix = {
    enable = true;
    enableReleaseChecks = false;

    base16Scheme = ./corduroy.yaml;
    polarity = "dark";

    targets = {
      console.enable = true;
      grub.enable = false;
    };

    image = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/wallpapers/nix-wallpaper-simple-dark-gray.png";
      hash = "sha256-JaLHdBxwrphKVherDVe5fgh+3zqUtpcwuNbjwrBlAok=";
    };

    fonts = {
      monospace = {
        package = pkgs.maple-mono.NF-CN;
        name = "Maple Mono NF CN";
      };
      sansSerif = {
        package = pkgs.maple-mono.NF-CN;
        name = "Maple Mono NF CN";
      };
      serif = {
        package = pkgs.maple-mono.NF-CN;
        name = "Maple Mono NF CN";
      };
      sizes = {
        applications = 11;
        terminal = 11;
      };
    };
  };
}
