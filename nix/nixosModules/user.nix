{ username, stateVersion, ... }:
{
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
        home = {
          username = username;
          homeDirectory = "/home/${username}";
          stateVersion = stateVersion;
        };
      };
    };
  };
}
