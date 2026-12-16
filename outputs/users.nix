{ inputs, lib, src, ... }: {
  options.outputs.users = lib.mkOption {
    type = lib.types.raw;
    default = inputs.self.lib.paths.attrset (src + /users);
  };
}