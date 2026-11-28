{ lib, src, ... }:
let
  reportPath = src + /facter.json;
in
{
  hardware.facter.reportPath = lib.mkIf (lib.pathExists reportPath) (lib.mkDefault reportPath);
}
