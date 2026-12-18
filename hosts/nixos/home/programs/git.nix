{ ... }:
{
  programs.git = {
    enable = true;
    signing = {
      key = "8769ADBFF11A42D0842A0F752A893FC66463D393";
      signByDefault = true;
    };
    settings = {
      user = {
        name = "elisiei";
        email = "yehorovye@disroot.org";
      };
      init.defaultBranch = "main";
    };
  };
}
