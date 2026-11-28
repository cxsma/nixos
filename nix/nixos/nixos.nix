{ src, outputs, ... }:
{
  specialArgs = { inherit src; };
  modules = with outputs.nixosModules; [
    disko
    facter
  ];
}
