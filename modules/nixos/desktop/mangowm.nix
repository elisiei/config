{ pkgs, ... }:
{
  programs.mango.enable = true;

  services.xserver.xkb = {
    layout = "es";
    variant = "winkeys";
  };

  hardware.graphics.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = false;
  };
  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    foot
    swaybg
  ];

  programs.bash.loginShellInit = ''
    if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
      mango
    fi
  '';

  programs.fish.loginShellInit = ''
    if test -z "$WAYLAND_DISPLAY"; and test (tty) = "/dev/tty1"
      mango
    end
  '';
}
