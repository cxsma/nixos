{ lib, outputs, ... }:
let
  modules = outputs.nixosModules;
  hosts = builtins.attrNames outputs.nixosConfigurations;
  excluded = [ "all" "auto" ] ++ hosts;
  filtered = lib.removeAttrs modules excluded;
  imports = lib.attrValues filtered;
in
{ inherit imports; }
