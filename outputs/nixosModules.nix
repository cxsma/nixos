{ inputs, src, ... }: {
  outputs.nixosModules = inputs.self.lib.imports.attrs (src + /nixosModules);
}
