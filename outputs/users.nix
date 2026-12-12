{ inputs, src, ... }: {
  outputs.users = inputs.self.lib.imports.attrs (src + /users);
}