{ lib, src, host, ... }: {
  hardware.facter.reportPath = let reportPath = src + /facter/${host}.json; in lib.mkIf (lib.pathExists reportPath) (lib.mkDefault reportPath);
}