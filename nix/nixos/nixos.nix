{ src, outputs, ... }:
{
  specialArgs = { inherit src; };
  modules = with outputs.nixosModules; [
    disko
    facter
    { nixpkgs.hostPlatform = "x86_64-linux"; }
  ];
}
