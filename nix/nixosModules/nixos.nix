{ outputs, ... }:
{
  imports = [ outputs.nixosModules.all ];
}
