username:
{ lib, outputs, ... }:
{
  imports = lib.optional (outputs.homeModules ? ${username}) (outputs.homeModules.${username});
}
