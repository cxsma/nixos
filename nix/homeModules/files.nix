{ lib, src, config, ... }:
{
  options = {
    files = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
      };
      source = lib.mkOption {
        type = lib.types.path;
        default = src + config.home.homeDirectory;
      };
    };
  };
  config = lib.mkIf (config.files.enable && builtins.pathExists config.files.source) {
    home.file = config.files.source
      |> lib.filesystem.listFilesRecursive
      |> lib.map (path: lib.nameValuePair (lib.path.removePrefix config.files.source path) { source = path; })
      |> lib.listToAttrs;
  };
}
