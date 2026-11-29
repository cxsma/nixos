{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src inputs outputs; };
  modules = with outputs.nixosModules; [
    inputs.home-manager.nixosModules.home-manager
    disko
    facter
  ];
}
