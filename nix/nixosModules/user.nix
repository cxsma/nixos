{ inputs, outputs, username, stateVersion, ... }:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  users = {
    users = {
      ${username} = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
      };
    };
  };
  home-manager = {
    users = {
      ${username} = {
        imports = [ outputs.homeModules.all ];
      };
    };
  };
}
