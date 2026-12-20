{ lib, src, ... }: {
  options.outputs.systems = lib.mkOption {
    type = lib.types.listOf (lib.types.enum lib.systems.flakeExposed);
    apply = lib.unique;
    default = (dir: dir
      |> lib.filesystem.listFilesRecursive
      |> lib.concatMap (path: path
        |> import
        |> lib.toList))
      (src + /systems);
  };
}