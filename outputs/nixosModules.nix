{ inputs, ... }: {
  outputs.nixosModules = inputs.self.lib.imports.attrs (inputs.self + /nixosModules);
}
