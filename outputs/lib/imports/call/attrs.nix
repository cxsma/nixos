{ inputs, lib, ... }: {
  outputs.lib.imports.call.attrs = dir: args: dir
    |> inputs.self.lib.imports.attrs
    |> lib.mapAttrs (_: path: import path args);
}
