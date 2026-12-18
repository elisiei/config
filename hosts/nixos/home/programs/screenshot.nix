{ pkgs, ... }:
{
  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    (writeShellScriptBin "screenshot" ''
      set -euo pipefail

      case "''${1:-}" in
        area)
          geom="$(${slurp}/bin/slurp)"
          [ -n "$geom" ] || exit 0
          ${grim}/bin/grim -g "$geom" - | ${wl-clipboard}/bin/wl-copy
          ;;
        screen)
          ${grim}/bin/grim - | ${wl-clipboard}/bin/wl-copy
          ;;
        *)
          echo "usage: screenshot {area|screen}" >&2
          exit 1
          ;;
      esac
    '')
  ];
}
