{ lib, outputs, osConfig, ... }:
let
  modules = outputs.homeModules;
  inherit (__curPos) file;
  filename = builtins.baseNameOf file; 
  name = lib.removeSuffix ".nix" filename;
  excluded = [ name ] ++ builtins.attrNames osConfig.home-manager.users;
  filtered = lib.removeAttrs modules excluded;
  imports = lib.attrValues filtered;
in
{ inherit imports; }
