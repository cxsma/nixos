{ lib, outputs, ... }:
let
  modules = outputs.nixosModules;
  inherit (__curPos) file;
  filename = builtins.baseNameOf file; 
  name = lib.removeSuffix ".nix" filename;
  excluded = [ name ] ++ builtins.attrNames outputs.nixosConfigurations;
  filtered = lib.removeAttrs modules excluded;
  imports = lib.attrValues filtered;
in
{ inherit imports; }
