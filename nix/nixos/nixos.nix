{ src, inputs, outputs, ... }:
let
  hostname = "nixos";
  username = "cxsma";
in
{
  specialArgs = { inherit src inputs outputs hostname username; };
  modules = [ outputs.nixosModules.${hostname} or outputs.nixosModules.all ];
}
