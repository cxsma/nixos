{ inputs, src, ... }: {
  outputs.nixosConfigurations = inputs.self.lib.imports.call.attrs (src + /nixosConfigurations) {};
}