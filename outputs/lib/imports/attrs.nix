{ inputs, lib, ... }: {
  outputs.lib.imports.attrs = dir: dir
    |> inputs.self.lib.imports.paths
    |> lib.map (path: path
       |> lib.path.removePrefix dir
       |> lib.removeSuffix ".nix"
       |> lib.path.subpath.components
       |> lib.flip lib.setAttrByPath path)
    |> lib.foldl lib.recursiveUpdate {};
}
