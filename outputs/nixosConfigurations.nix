{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.nixosConfigurations = inputs.self.lib.imports.call.attrs (src + /nixosConfigurations) {};
}