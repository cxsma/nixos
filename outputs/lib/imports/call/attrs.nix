{ inputs, lib, ... }@at: {
  outputs.lib.imports.call.attrs = dir: args: dir
    |> inputs.self.lib.imports.attrs
    |> lib.mapAttrs (name: path: import path (at // { inherit dir name path; } // args));
}
