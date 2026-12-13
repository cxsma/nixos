{ inputs, lib, src, ... }: {
  options.outputs.lib = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.lib = {
  };
}