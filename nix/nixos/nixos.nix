{ src, inputs, outputs, ... }:
{
  specialArgs = {
    inherit src inputs;
    outputs = { inherit (outputs) nixosModules homeModules; };
  };
  modules = [
    outputs.nixosModules.all
    { home-manager.sharedModules = [ outputs.homeModules.all ]; }
  ];
}
