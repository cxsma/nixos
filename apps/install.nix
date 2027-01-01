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
    let optional = $"optional/($host).nix"
    mkdir optional
    touch $optional
    git add -N $optional
    let facter = $"facter/($host).json"
    mkdir facter
    nixos-facter -o $facter
    git add -N $facter
    let root = (git rev-parse --show-toplevel)
    disko-install --flake ($root)#($host) --disk main $disk --extra-files $root /etc/nixos
    try {
      disko --flake ($root)#($host) --mode mount
      nixos-enter
    } finally {
      try { umount -R /mnt }
    }
  }
''