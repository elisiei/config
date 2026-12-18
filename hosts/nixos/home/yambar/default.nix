{ pkgs, lib, config, ... }:
let
  fontSize = 13;
  px = n: (n * fontSize + 6) / 13;

  fontUI = "Inter:style=SemiBold:pixelsize=${toString fontSize}";
  fontBold = "Inter:style=Bold:pixelsize=${toString fontSize}";
  fontIcon = "Symbols Nerd Font:pixelsize=${toString (px 15)}";
  fontPill = "Symbols Nerd Font:pixelsize=${toString (px 20)}";

  c = config.lib.stylix.colors;
  bg = "${c.base00}ff";
  fg = "${c.base06}ff";
  fgDim = "${c.base03}ff";
  fgMid = "${c.base04}ff";
  accent = "${c.base0B}ff";
  red = "${c.base08}ff";
  blue = "${c.base0D}ff";
  purple = "${c.base0E}ff";
  cyan = "${c.base0C}ff";

  i = {
    nixos = "";
    music = "󰝚";
    pause = "󰏤";
    volHigh = "󰕾";
    volMid = "󰖀";
    volLow = "󰕿";
    volMute = "󰖁";
    wifi = "󰖩";
    wifiOff = "󰖪";
    eth = "󰈀";
    btOn = "󰂯";
    btOff = "󰂲";
    bolt = "󰂄";
    temp = "󰔏";
    batt = [ "󰂎" "󰁻" "󰁽" "󰁿" "󰂁" "󰁹" ];
  };

  circled = n: builtins.fromJSON ''"\udb83\u${lib.toLower (lib.toHexString (56480 + 2 * (n - 1)))}"'';

  mmsg = "/run/current-system/sw/bin/mmsg";

  str = text: attrs: { string = { inherit text; } // attrs; };
  sep = str "│" { foreground = fgDim; margin = px 10; };
  icon = text: fgc: str text { font = fontIcon; foreground = fgc; right-margin = px 6; };

  tagsScript = pkgs.writeShellScript "yambar-mango-tags" ''
    export PATH=${lib.makeBinPath [ pkgs.jq pkgs.coreutils ]}:$PATH
    mmsg=${mmsg}

    pick_mon() {
      $mmsg get all-monitors 2>/dev/null | jq -r '.monitors[] | select(.active == true) | .name' | head -n1
    }

    emit() {
      local mon="$1"
      $mmsg get tags "$mon" 2>/dev/null | jq -r '
        .tags as $tags
        | range(1; 10) as $n
        | ($tags | map(select(.index == $n)) | first) as $t
        | "ws\($n)|string|" + (
            if $t == null then "empty"
            elif $t.is_active then "focused"
            elif $t.client_count > 0 then "occupied"
            else "empty" end)'
      echo
    }

    mon="$(pick_mon)"
    [ -n "$mon" ] || mon="HDMI-A-1"
    emit "$mon"

    $mmsg watch tags "$mon" 2>/dev/null | while read -r line; do
      printf '%s\n' "$line" | jq -r '
        .tags as $tags
        | range(1; 10) as $n
        | ($tags | map(select(.index == $n)) | first) as $t
        | "ws\($n)|string|" + (
            if $t == null then "empty"
            elif $t.is_active then "focused"
            elif $t.client_count > 0 then "occupied"
            else "empty" end)'
      echo
    done
  '';

  media = pkgs.writeShellScript "yambar-media" ''
    export PATH=${lib.makeBinPath [ pkgs.playerctl pkgs.coreutils ]}:$PATH
    printf 'state|string|none\ntrack|string|\n\n'
    playerctl --follow metadata --format '{{status}}	{{artist}}	{{title}}' 2>/dev/null |
      while IFS=$'\t' read -r status artist title; do
        case "$status" in
          Playing) st=playing ;;
          Paused)  st=paused ;;
          *)       st=none ;;
        esac
        if [ -n "$artist" ]; then track="$artist - $title"; else track="$title"; fi
        printf 'state|string|%s\ntrack|string|%s\n\n' "$st" "$track"
      done
  '';

  connectivity = pkgs.writeShellScript "yambar-net" ''
    export PATH=${lib.makeBinPath [ pkgs.networkmanager pkgs.bluez pkgs.coreutils pkgs.gnugrep ]}:$PATH
    while true; do
      net=none
      if nmcli -t -f TYPE,STATE device 2>/dev/null | grep -q '^ethernet:connected'; then
        net=ethernet
      elif nmcli -t -f TYPE,STATE device 2>/dev/null | grep -q '^wifi:connected'; then
        net=wifi
      fi
      bt=none
      if ls /sys/class/bluetooth/hci* >/dev/null 2>&1; then
        bt=off
        timeout 2 bluetoothctl show 2>/dev/null | grep -q 'Powered: yes' && bt=on
      fi
      printf 'net|string|%s\nbt|string|%s\n\n' "$net" "$bt"
      sleep 5
    done
  '';

  batteryScript = pkgs.writeShellScript "yambar-battery" ''
    bat=""
    for b in /sys/class/power_supply/*; do
      [ -r "$b/type" ] || continue
      read -r t < "$b/type" || continue
      [ "$t" = "Battery" ] || continue
      if [ -r "$b/scope" ]; then
        read -r s < "$b/scope"
        [ "$s" = "Device" ] && continue
      fi
      [ -r "$b/capacity" ] || continue
      bat="$b"
      break
    done

    if [ -z "$bat" ]; then
      printf 'present|bool|false\n\n'
      exec ${pkgs.coreutils}/bin/sleep infinity
    fi

    while true; do
      read -r cap < "$bat/capacity"
      read -r st  < "$bat/status"
      case "$st" in
        Charging|Full) st=charging ;;
        *)             st=discharging ;;
      esac
      printf 'present|bool|true\ncapacity|range:0-100|%d\nstate|string|%s\n\n' "$cap" "$st"
      ${pkgs.coreutils}/bin/sleep 10
    done
  '';

  cpuTemp = pkgs.writeShellScript "yambar-cputemp" ''
    sensor=""
    for h in /sys/class/hwmon/hwmon*; do
      read -r n < "$h/name" || continue
      case "$n" in
        k10temp|zenpower|coretemp) sensor="$h/temp1_input"; break ;;
      esac
    done

    if [ -z "$sensor" ]; then
      printf 'temp|int|0\n\n'
      exec ${pkgs.coreutils}/bin/sleep infinity
    fi

    while true; do
      read -r t < "$sensor"
      printf 'temp|int|%d\n\n' "$((t / 1000))"
      ${pkgs.coreutils}/bin/sleep 3
    done
  '';

  workspace = n:
    let
      click = "${mmsg} dispatch view,${toString n},0";
      label = fgc: str (toString n) { foreground = fgc; font = fontBold; margin = px 7; on-click = click; };
    in {
      map = {
        conditions = {
          "ws${toString n} == focused" = [
            (if n < 10
             then str (circled n) { font = fontPill; foreground = fg; margin = px 4; on-click = click; }
             else str "10" { font = fontBold; foreground = bg; margin = px 5;
                             deco.background.color = fg; on-click = click; })
          ];
          "ws${toString n} == occupied" = [ (label fg) ];
        };
        default = [ (label fgDim) ];
      };
    };
in
{
  home.packages = [
    pkgs.inter
    pkgs.nerd-fonts.symbols-only
  ];
  fonts.fontconfig.enable = true;

  programs.yambar = {
    enable = true;
    systemd.enable = true;

    settings.bar = {
      location = "top";
      height = px 30;
      layer = "top";
      background = bg;
      foreground = fg;
      font = "${fontUI}, ${fontIcon}";
      spacing = 0;
      left-margin = px 12;
      right-margin = px 12;

      left = [
        { label.content = [ (str i.nixos { font = fontIcon; foreground = blue; right-margin = px 12; }) ]; }
        {
          script = {
            path = "${tagsScript}";
            content = map workspace (lib.range 1 9);
          };
        }
        {
          script = {
            path = "${media}";
            content = [
              {
                map = {
                  conditions = {
                    "state == none" = [ { empty = { }; } ];
                    "state == playing" = [
                      (str i.music { font = fontIcon; foreground = accent; left-margin = px 18; right-margin = px 8; })
                      (str "{track}" { max = 48; foreground = fg; on-click = "${pkgs.playerctl}/bin/playerctl play-pause"; })
                    ];
                  };
                  default = [
                    (str i.pause { font = fontIcon; foreground = fgMid; left-margin = px 18; right-margin = px 8; })
                    (str "{track}" { max = 48; foreground = fgMid; on-click = "${pkgs.playerctl}/bin/playerctl play-pause"; })
                  ];
                };
              }
            ];
          };
        }
      ];

      right = [
        {
          script = {
            path = "${batteryScript}";
            content = [
              {
                map = {
                  conditions."~present" = [ { empty = { }; } ];
                  default = [
                    {
                      map = {
                        conditions."state == charging" = [ (icon i.bolt accent) ];
                        default = [
                          { ramp = { tag = "capacity"; items = map (b: icon b accent) i.batt; }; }
                        ];
                      };
                    }
                    {
                      map = {
                        conditions."capacity < 20" = [ (str "{capacity}%" { font = fontBold; foreground = red; right-margin = px 14; }) ];
                        default = [ (str "{capacity}%" { font = fontBold; right-margin = px 14; }) ];
                      };
                    }
                  ];
                };
              }
            ];
          };
        }
        {
          pulse = {
            content = [
              {
                map = {
                  conditions."sink_muted" = [
                    (icon i.volMute fgDim)
                    (str "{sink_percent}%" { font = fontBold; foreground = fgDim; right-margin = px 14; })
                  ];
                  default = [
                    {
                      ramp = {
                        tag = "sink_percent";
                        items = map (v: icon v cyan) [ i.volLow i.volMid i.volHigh ];
                      };
                    }
                    (str "{sink_percent}%" { font = fontBold; right-margin = px 14; })
                  ];
                };
              }
            ];
          };
        }
        {
          script = {
            path = "${connectivity}";
            content = [
              {
                map = {
                  conditions = {
                    "net == wifi" = [ (icon i.wifi cyan) ];
                    "net == ethernet" = [ (icon i.eth cyan) ];
                  };
                  default = [ (icon i.wifiOff fgDim) ];
                };
              }
              {
                map = {
                  conditions."bt == none" = [ { empty = { }; } ];
                  conditions."bt == on" = [ (str i.btOn { font = fontIcon; foreground = blue; left-margin = px 6; }) ];
                  default = [ (str i.btOff { font = fontIcon; foreground = fgDim; left-margin = px 6; }) ];
                };
              }
            ];
          };
        }
        {
          clock = {
            time-format = "%-I:%M %p";
            date-format = "%b %-d, %a";
            content = [
              sep
              (str "{date}" { font = fontBold; foreground = purple; })
              sep
              (str "{time}" { font = fontBold; foreground = blue; })
            ];
          };
        }
        {
          script = {
            path = "${cpuTemp}";
            content = [
              sep
              {
                map = {
                  conditions."temp >= 80" = [
                    (icon i.temp red)
                    (str "{temp}°C" { font = fontBold; foreground = red; })
                  ];
                  default = [
                    (icon i.temp accent)
                    (str "{temp}°C" { font = fontBold; })
                  ];
                };
              }
            ];
          };
        }
      ];
    };
  };
}
