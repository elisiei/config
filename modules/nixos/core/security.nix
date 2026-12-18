{ ... }:
{
  security.sudo.enable = false;
  security.doas = {
    enable = true;
    extraRules = [
      {
        users = [ "elisiei" ];
        keepEnv = true;
        persist = true;
      }
    ];
  };
}
