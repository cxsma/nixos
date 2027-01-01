{ lib, ... }@pkgs: (name: deps: text: pkgs.writers.writeNuBin name { makeWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath deps) ]; } text)
"install"
(with pkgs; [
  nix
  shadow
  coreutils
  util-linux
  nixos-install-tools
  git
  disko
  nixos-facter
])
''
  def main [ host disk ] {
    let rootdir = (git rev-parse --show-toplevel)
    let flake = $"($rootdir)#($host)"
    let optionaldir = $"($rootdir)/optional"
    let optional = $"($optionaldir)/($host).nix"
    let facterdir = $"($rootdir)/facter"
    let facter = $"($facterdir)/($host).json"
    mkdir $optionaldir
    touch $optional
    git add -N $optional
    mkdir $facterdir
    nixos-facter -o $facter
    git add -N $facter
    disko-install --flake $flake --disk main $disk --extra-files $rootdir /etc/nixos
    try {
      disko --flake $flake --mode mount
      nixos-enter
    } finally {
      try { umount -R /mnt }
    }
  }
''