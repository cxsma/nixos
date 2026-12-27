{ lib, src, host, ... }: {
  imports = let mod = src + /optional/${host}.nix; in lib.optional (builtins.pathExists mod && builtins.readFile mod != "") mod;
}