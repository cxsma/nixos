{ lib, src, inputs, outputs, hostname, username, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs hostname username; };
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}