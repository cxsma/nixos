{ inputs, outputs, username, ... }:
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
        imports = [ outputs.homeModules.${username} or outputs.homeModules.all ];
      };
    };
  };
}
