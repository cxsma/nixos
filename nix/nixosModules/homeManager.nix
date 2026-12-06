{ lib, src, inputs, outputs, config, hostname, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    extraSpecialArgs = { inherit src inputs outputs; };
    useGlobalPkgs = true;
    useUserPackages = false;
    users = lib.pipe config.users.users [
      (lib.filterAttrs (_: user: user.isNormalUser))
      (lib.mapAttrs (username: _: {
        _module.args = { inherit hostname username; };
        imports = lib.optional (outputs.homeModules ? ${username}) (outputs.homeModules.${username});
      }))
    ];
  };
}
