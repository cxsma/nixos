{ inputs, lib, src, ... }: {
  options.outputs.hosts = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.attrset (src + /hosts);
  };
}