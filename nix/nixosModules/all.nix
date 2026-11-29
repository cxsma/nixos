{ lib, outputs, ... }:
let
  modules = outputs.nixosModules;
  inherit (__curPos) file;
  filename = builtins.baseNameOf file; 
  name = lib.removeSuffix ".nix" filename;
  filtered = lib.removeAttrs modules [ name ];
  imports = lib.attrValues filtered;
in
{ inherit imports; }
