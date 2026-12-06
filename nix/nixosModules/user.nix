{ inputs, outputs, username, ... }:
{
  users = {
    users = {
      ${username} = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
      };
    };
  };
}
