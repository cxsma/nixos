{ inputs, lib, src, ... }: {
  options.outputs.apps = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw; in deep;
    default = let dir = src + /apps; in
      lib.genAttrs inputs.self.systems (system: dir
        |> lib.filesystem.listFilesRecursive
        |> lib.map (path: path
          |> lib.path.removePrefix dir
          |> lib.removeSuffix ".nix"
          |> lib.path.subpath.components
          |> lib.flip lib.setAttrByPath path)
        |> lib.foldl lib.recursiveUpdate {}
        |> lib.mapAttrsRecursive (components: path: (inputs.nixpkgs.legacyPackages.${system}.callPackage path { inherit inputs lib src system; })
          |> (result: if lib.isDerivation result then lib.getExe result else result)
          |> (program: { type = "app"; inherit program; }))
      );
  };
}