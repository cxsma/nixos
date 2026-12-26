{ lib, src, host, ... }: {
  imports = let mod = src + /${host}.nix; in lib.optional (builtins.pathExists mod) mod;
}