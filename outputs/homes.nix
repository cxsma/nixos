{ inputs, src, ... }: {
  outputs.homes = inputs.self.lib.imports.attrs (src + /homes);
}