{ lib, host, ... }: {
  networking = {
    hostName = lib.mkDefault host;
  };
}