{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src, inputs, outputs; };
  modules = with outputs.nixosModules; [
    inputs.disko.nixosModules.disko
    inputs.home-manager.nixosModules.home-manager
    disko
    facter
  ];
}
