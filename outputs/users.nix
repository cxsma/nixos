{ inputs, lib, src, ... }: {
  options.outputs.users = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.raw; };
  config.outputs.users = inputs.self.lib.imports.attrs (src + /users);
}