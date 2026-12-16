{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.call.attrset (src + /nixosConfigurations) {};
  };
}