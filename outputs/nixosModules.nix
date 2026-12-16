{ inputs, lib, src, ... }: {
  options.outputs.nixosModules = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.attrset (src + /nixosModules);
  };
}
