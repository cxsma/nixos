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
    mkdir -p "optional"
    touch "optional/$host.nix"
    git add -N "optional/$host.nix"
    mkdir -p "facter"
    nixos-facter -o "facter/$host.json"
    git add -N "facter/$host.json"
    disko-install --flake ".#$host" --disk main "$disk" --extra-files "$(pwd)" "/etc/nixos"
    disko --flake ".#$host" --mode mount
    nixos-enter --root "/mnt" -c "passwd root"
    umount -R "/mnt"
  '';
}