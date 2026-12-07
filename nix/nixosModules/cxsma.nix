{ outputs, ... }:
{
  imports = [ outputs.nixosModules.homeManager ];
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
