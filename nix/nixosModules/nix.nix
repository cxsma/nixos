{ inputs, ... }:
{
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" "pipe-operators" ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    optimise = {
      automatic = true;
    };
    channel = {
      enable = false;
    };
    registry = {
      nixpkgs = {
        flake = inputs.nixpkgs;
      };
    };
    nixPath = [ "nixpkgs=flake:nixpkgs" ];
  };
}
