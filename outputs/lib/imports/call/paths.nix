{ inputs, lib, ... }: {
  outputs.lib.imports.call.paths = dir: args: dir
    |> inputs.self.lib.imports.paths
    |> lib.map (path: import path (args // { inherit dir path; }));
}
