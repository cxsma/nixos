{ inputs, lib, ... }@at: {
  outputs.lib.imports.call.paths = dir: args: dir
    |> inputs.self.lib.imports.paths
    |> lib.map (path: import path (at // { inherit dir path; } // args));
}
