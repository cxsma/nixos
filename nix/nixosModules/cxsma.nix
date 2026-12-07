{ outputs, ... }:
{
  users = {
    users = {
      cxsma = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
      };
    };
  };
  home-manager = {
    users = {
      cxsma = {
        imports = [ outputs.homeModules.cxsma ];
      };
    };
  };
}
