{ lib, ... }: {
  options.outputs.systems = lib.mkOption {
    type = lib.types.listOf (lib.types.enum lib.systems.flakeExposed);
    apply = lib.unique;
    default = [ "x86_64-linux" ];
  };
}