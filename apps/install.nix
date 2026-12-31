pkgs: pkgs.writeShellApplication {
  name = "install";
  runtimeInputs = with pkgs; [
    nix
    shadow
    coreutils
    util-linux
    nixos-install-tools
    git
    disko
    nixos-facter
  ];
  text = ''
    host="$1"
    disk="$2"
    root="$(git rev-parse --show-toplevel)"
    trap "umount -R /mnt || true" EXIT
    mkdir -p "optional"
    touch "optional/$host.nix"
    git add -N "optional/$host.nix"
    mkdir -p "facter"
    nixos-facter -o "facter/$host.json"
    git add -N "facter/$host.json"
    disko-install --flake "$root#$host" --disk main "$disk" --extra-files "$root" "/etc/nixos"
    disko --flake "$root#$host" --mode mount
    nixos-enter --root "/mnt" -c "passwd root"
  '';
}