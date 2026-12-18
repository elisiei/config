{ pkgs, ... }:
{
  fonts = {
    packages = with pkgs; [
      maple-mono.NF-CN
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "Maple Mono NF CN" ];
        sansSerif = [ "Maple Mono NF CN" ];
        serif = [ "Maple Mono NF CN" ];
      };
    };
  };
}
