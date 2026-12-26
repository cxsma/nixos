{ lib, ... }: {
  system = {
    stateVersion = lib.mkDefault lib.trivial.release;
  };
}