{ inputs, lib, src, ... }: {
  options.outputs.nixosModules = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw in deep;
    default = inputs.self.lib.paths.attrset (src + /nixosModules);
  };
}
