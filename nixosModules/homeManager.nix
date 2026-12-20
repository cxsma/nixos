{ lib, src, inputs, ... }: {
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs; };
    useGlobalPkgs = true;
    useUserPackages = false;
  };
}