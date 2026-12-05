{ outputs, ... }:
{
  home-manager = {
    sharedModules = [ outputs.homeModules.all ];
  };
}
