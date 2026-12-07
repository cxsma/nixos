{ ... }:
hostname:
{ lib, outputs, ... }:
{
  imports = lib.optional (outputs.nixosModules ? ${hostname}) (outputs.nixosModules.${hostname});
}
