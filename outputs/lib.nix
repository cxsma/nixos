{ inputs, lib, src, ... }: {
  options.outputs.lib = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw; in deep;
    default = let dir = src + /lib; args = { inherit inputs lib src; }; in dir
      |> lib.filesystem.listFilesRecursive
      |> lib.map (path: path
        |> lib.path.removePrefix dir
        |> lib.removeSuffix ".nix"
        |> lib.path.subpath.components
        |> lib.flip lib.setAttrByPath path)
      |> lib.foldl lib.recursiveUpdate {}
      |> lib.mapAttrsRecursive (components: path: import path args);
  };
}