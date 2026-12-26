{ lib, src, ... }: {
  hardware.facter.reportPath = let reportPath = src + /facter.json; in lib.mkIf (lib.pathExists reportPath) (lib.mkDefault reportPath);
}