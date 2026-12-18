{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  xdg.configFile."mango/config.toml".text = ''
    exec_once = "bash /home/elisiei/nixos-config/scripts/random-wallpaper.sh"

    [global]
    xkb_rules_layout = "es"
    xkb_rules_variant = "winkeys"
    repeat_rate = 25
    repeat_delay = 600
    numlock_on = 1

    mouse_natural_scrolling = false
    trackpad_natural_scrolling = false
    tap_to_click = true

    border_px = 1
    border_color = 0x${c.base03}ff
    focus_color = 0x${c.base0D}ff
    gap_inner_horizontal = 5
    gap_inner_vertical = 5
    gap_outer_horizontal = 10
    gap_outer_vertical = 10

    animation_duration_move = 200
    animation_duration_open = 150
    animation_duration_tag = 140
    animation_duration_close = 200
    animation_duration_focus = 0
    animation_duration_workspace_overview_open = 120
    animation_duration_workspace_overview_close = 120
    animation_duration_workspace_overview_move = 160

    [keybind.default]
    "Super+r" = "reload_config"
    "Super+q" = "killclient"
    "Super+Shift+m" = "quit"

    "Super+t" = "spawn,foot"
    "Super+d" = "spawn,fuzzel"
    "Super+b" = "spawn,librewolf"

    "Print" = "spawn,screenshot screen"
    "Super+Print" = "spawn,screenshot area"
    "Super+w" = "spawn,bash /home/elisiei/nixos-config/scripts/random-wallpaper.sh"

    "Super+Left" = "focusdir,left"
    "Super+Right" = "focusdir,right"
    "Super+Up" = "focusdir,up"
    "Super+Down" = "focusdir,down"

    "Super+Shift+Left" = "move_client,left"
    "Super+Shift+Right" = "move_client,right"
    "Super+Shift+Up" = "move_client,up"
    "Super+Shift+Down" = "move_client,down"

    "Super+v" = "togglefloating"
    "Super+f" = "togglefullscreen"
    "Super+n" = "switch_layout"

    "Super+1" = "view,1,0"
    "Super+2" = "view,2,0"
    "Super+3" = "view,3,0"
    "Super+4" = "view,4,0"
    "Super+5" = "view,5,0"
    "Super+6" = "view,6,0"
    "Super+7" = "view,7,0"
    "Super+8" = "view,8,0"
    "Super+9" = "view,9,0"

    "Super+Shift+1" = "tag,1,0"
    "Super+Shift+2" = "tag,2,0"
    "Super+Shift+3" = "tag,3,0"
    "Super+Shift+4" = "tag,4,0"
    "Super+Shift+5" = "tag,5,0"
    "Super+Shift+6" = "tag,6,0"
    "Super+Shift+7" = "tag,7,0"
    "Super+Shift+8" = "tag,8,0"
    "Super+Shift+9" = "tag,9,0"

    [mousebind.default]
    "Super+btn_left" = "moveresize,curmove"
    "Super+btn_right" = "moveresize,curresize"
  '';
}
