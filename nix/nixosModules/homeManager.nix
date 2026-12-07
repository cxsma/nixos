{ lib, src, inputs, outputs, config, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs; };
    useGlobalPkgs = true;
    useUserPackages = false;
  };
}
