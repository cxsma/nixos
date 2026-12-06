{ lib, outputs, osConfig, ... }:
let
  modules = outputs.homeModules;
  users = builtins.attrNames osConfig.home-manager.users;
  excluded = [ "all" "auto" ] ++ users;
  filtered = lib.removeAttrs modules excluded;
  imports = lib.attrValues filtered;
in
{ inherit imports; }
