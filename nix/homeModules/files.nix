{ lib, src, config, ... }:
let
  walk = rel: abs:
    lib.concatMapAttrs
      (name: type:
        if type == "directory"
        then walk "${rel}${name}/" "${abs}/${name}"
        else { "${rel}${name}".source = "${abs}/${name}"; })
      (builtins.readDir abs);
in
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
  config = lib.mkIf config.files.enable { home.file = lib.mkIf (builtins.pathExists config.files.source) (walk "" config.files.source); };
}
