{ inputs, lib, src, ... }: {
  options.outputs.homeModules = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.homeModules = inputs.self.lib.imports.attrs (src + /homeModules);
}