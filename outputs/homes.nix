{ inputs, lib, src, ... }: {
  options.outputs.homes = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.attrset (src + /homes);
  };
}