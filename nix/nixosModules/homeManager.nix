{ lib, src, inputs, outputs, config, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs; };
    useGlobalPkgs = true;
    useUserPackages = false;
    users = lib.pipe config.users.users [
      (lib.filterAttrs (_: user: user.isNormalUser))
      (lib.mapAttrs (name: _: {
        imports = lib.optional (outputs.homeModules ? ${name}) (outputs.homeModules.${name});
      }))
    ];
  };
}
