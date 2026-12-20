{ inputs, lib, ... }: {
  imports = lib.collect lib.isPath inputs.self.nixosModules ++ [ { _module.args.hostname = "nixos"; } ];
}