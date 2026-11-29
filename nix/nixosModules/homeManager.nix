{ lib, src, inputs, outputs, hostname, username, stateVersion, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs hostname username stateVersion; };
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}