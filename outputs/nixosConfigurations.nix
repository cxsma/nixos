{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw in deep;
    default = inputs.self.lib.paths.call.attrset (src + /nixosConfigurations) {};
  };
}