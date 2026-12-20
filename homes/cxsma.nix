{ inputs, lib, ... }: {
  imports = lib.collect lib.isPath inputs.self.homeModules;
}