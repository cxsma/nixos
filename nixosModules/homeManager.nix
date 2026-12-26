{ inputs, lib, src, ... }: {
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit inputs lib src; };
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}