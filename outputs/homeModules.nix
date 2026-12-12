{ inputs, src, ... }: {
  outputs.homeModules = inputs.self.lib.imports.attrs (src + /homeModules);
}