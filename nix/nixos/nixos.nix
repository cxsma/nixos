{ src, inputs, outputs, ... }:
{
  specialArgs = { inherit src; };
  modules = with outputs.nixosModules; [
    inputs.disko.nixosModules.disko
    disko
    facter
  ];
}
