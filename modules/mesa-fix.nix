{ inputs, pkgs, ... }:
let
  hyprPkgs = inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  hardware.graphics = {
    enable = true;
    package = hyprPkgs.mesa;
    # only if you use 32-bit graphics (e.g. Steam)
    # package32 = hyprPkgs.pkgsi686Linux.mesa;
  };
}
