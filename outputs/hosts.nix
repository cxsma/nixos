{ inputs, src, ... }: {
  outputs.hosts = inputs.self.lib.imports.attrs (src + /hosts);
}