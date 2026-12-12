{ lib, ... }: {
  outputs.lib.imports.paths = lib.filesystem.listFilesRecursive;
}
