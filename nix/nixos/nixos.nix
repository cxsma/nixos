{ lib, src, inputs, outputs, ... }:
let
  hostname = "nixos";
  username = "cxsma";
  stateVersion = lib.trivial.release;
in
{
  specialArgs = { inherit src inputs outputs hostname username stateVersion; };
  modules = [
    outputs.nixosModules.all
    { home-manager.sharedModules = [ outputs.homeModules.all ]; }
  ];
}
