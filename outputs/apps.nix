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
          |> lib.mapAttrsRecursive (components: path: (import path { inherit inputs lib src system; pkgs = inputs.nixpkgs.legacyPackages.${system}; })
            |> (drv: { type = "app"; program = drv; }))
      );
  };
}