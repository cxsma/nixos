{ lib, outputs, hostname, ... }:
{
  imports = lib.optional (outputs.nixosModules ? ${hostname}) (outputs.nixosModules.${hostname});
}
