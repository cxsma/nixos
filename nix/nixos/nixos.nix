{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs; };
  modules = [
    outputs.nixosModules.all
    { home-manager.sharedModules = [ outputs.homeModules.all ]; }
  ];
}
