{ inputs, lib, ... }: {
  outputs.lib.imports.call.attrs = dir: args: dir
    |> inputs.self.lib.imports.attrs
    |> lib.mapAttrs (name: path: import path (args // { inherit dir name path; }));
}
