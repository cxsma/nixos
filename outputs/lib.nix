{ inputs, lib, src, ... }: {
  options.outputs.lib = lib.mkOption { type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw in deep; };
  config.outputs.lib = {
    paths = {
      list = lib.filesystem.listFilesRecursive;
      attrset = dir: dir
        |> inputs.self.lib.paths.list
        |> lib.map (path: path
          |> lib.path.removePrefix dir
          |> lib.removeSuffix ".nix"
          |> lib.path.subpath.components
          |> lib.flip lib.setAttrByPath path)
        |> lib.foldl lib.recursiveUpdate {};
      call = {
        list = dir: args: dir
          |> inputs.self.lib.paths.list
          |> lib.map (path: import path ({ inherit inputs lib src dir path; } // args));
        attrset = dir: args: dir
          |> inputs.self.lib.paths.attrset
          |> lib.mapAttrs (name: path: import path ({ inherit inputs lib src dir name path; } // args));
      };
    };
  };
}