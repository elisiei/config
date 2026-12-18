{ pkgs, inputs, ... }:
let
  unfetch = inputs.chikof.packages.${pkgs.stdenv.hostPlatform.system}.unfetch;
in
{
  home.packages = [ unfetch ];
}
