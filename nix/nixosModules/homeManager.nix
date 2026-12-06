{ src, inputs, outputs, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}