{ inputs, lib, src, ... }: {
  options.outputs.homeModules = lib.mkOption { type = lib.types.raw; };
  config.outputs.homeModules = inputs.self.lib.paths.attrset (src + /homeModules);
}