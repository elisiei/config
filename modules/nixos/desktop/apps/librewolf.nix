{ ... }:
{
  programs.firefox.enable = false;

  xdg = {
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
    };
    mime = {
      enable = true;
      defaultApplications = {
        "text/html" = [ "librewolf.desktop" ];
        "application/xhtml+xml" = [ "librewolf.desktop" ];
        "x-scheme-handler/http" = [ "librewolf.desktop" ];
        "x-scheme-handler/https" = [ "librewolf.desktop" ];
        "x-scheme-handler/about" = [ "librewolf.desktop" ];
        "x-scheme-handler/unknown" = [ "librewolf.desktop" ];
      };
    };
  };

  environment.sessionVariables = {
    BROWSER = "librewolf";
  };
}
