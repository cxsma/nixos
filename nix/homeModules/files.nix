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
    home.file = lib.pipe config.files.source [
      (builtins.readDir)
      (lib.mapAttrs (name: type: { source = config.files.source + /${name}; recursive = true; }))
    ];
  };
}
