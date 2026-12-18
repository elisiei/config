{ ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        prompt = "> ";
        placeholder = "";
        icons-enabled = false;
        terminal = "foot";
        lines = 12;
        width = 50;
        horizontal-pad = 18;
        vertical-pad = 14;
        inner-pad = 8;
        layer = "overlay";
      };
      border = {
        width = 1;
        radius = 0;
      };
    };
  };
}
