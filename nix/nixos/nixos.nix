{ lib, src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs outputs; };
  modules = lib.optional (outputs.nixosModules ? nixos) (outputs.nixosModules.nixos);
}
