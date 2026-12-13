{ inputs, lib, src, ... }: {
  options.outputs.nixosModules = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.nixosModules = inputs.self.lib.imports.attrs (src + /nixosModules);
}
