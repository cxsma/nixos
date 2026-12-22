{ lib, src, ... }: {
  options.outputs.systems = lib.mkOption {
    type = lib.types.listOf (lib.types.enum lib.systems.flakeExposed);
    apply = lib.unique;
    default = let dir = src + /systems; in dir
      |> lib.filesystem.listFilesRecursive
      |> lib.concatMap (path: path
        |> import
        |> lib.toList);
  };
}