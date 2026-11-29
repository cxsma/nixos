{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs outputs; };
  modules = [
    outputs.nixosModules.all
    inputs.home-manager.nixosModules.home-manager
  ];
}
