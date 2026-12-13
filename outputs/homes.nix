{ inputs, lib, src, ... }: {
  options.outputs.homes = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.homes = inputs.self.lib.paths.attrset (src + /homes);
}