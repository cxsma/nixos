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
}
