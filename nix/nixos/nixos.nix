{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs outputs; };
  modules = [ outputs.nixosModules.nixos ];
}
