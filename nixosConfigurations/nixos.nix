{ inputs, lib, src, ... }: {
  modules = let mod = src + /configuration.nix; in lib.optional (builtins.pathExists mod) mod;
  hosts.nixos = inputs.self.hosts.nixos;
  users.cxsma = inputs.self.users.cxsma;
  homes.cxsma = inputs.self.homes.cxsma;
}