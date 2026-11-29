{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs outputs; };
  modules = [
    outputs.nixosModules.all
    { home-manager.sharedModules = [ outputs.homeModules.all ]; }
    inputs.home-manager.nixosModules.home-manager
  ];
}
