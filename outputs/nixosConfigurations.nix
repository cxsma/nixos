{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw in deep;
    default = (dir: dir
      |> lib.filesystem.listFilesRecursive
      |> lib.map (path: path
        |> lib.path.removePrefix dir
        |> lib.removeSuffix ".nix"
        |> lib.path.subpath.components
        |> (components: lib.setAttrByPath components (import path { inherit inputs lib src dir path; name = lib.last components; })))
      |> lib.foldl lib.recursiveUpdate {})
      (src + /nixosConfigurations);
  };
}