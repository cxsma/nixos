{ inputs, lib, src, ... }: {
  options.outputs.homeModules = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.attrset (src + /homeModules);
  };
}