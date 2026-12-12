{
  inputs = {
    nixpkgs = {
      type = "github";
      owner = "nixos";
      repo = "nixpkgs";
      ref = "nixos-unstable";
    };
    home-manager = {
      type = "github";
      owner = "nix-community";
      repo = "home-manager";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    disko = {
      type = "github";
      owner = "nix-community";
      repo = "disko";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
  };
  outputs = inputs: (inputs.nixpkgs.lib.evalModules {
    specialArgs = { inherit inputs; src = ./.; };
    modules = inputs.nixpkgs.lib.filesystem.listFilesRecursive ./outputs ++ [ { options.outputs = inputs.nixpkgs.lib.mkOption { type = inputs.nixpkgs.lib.types.lazyAttrsOf inputs.nixpkgs.lib.types.anything; }; } ];
  }).config.outputs;
}
