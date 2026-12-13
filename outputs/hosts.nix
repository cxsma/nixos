{ inputs, lib, src, ... }: {
  options.outputs.hosts = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.hosts = inputs.self.lib.imports.attrs (src + /hosts);
}