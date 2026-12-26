{ inputs, lib, src, ... }: {
  hosts.nixos = inputs.self.hosts.nixos;
  users.cxsma = inputs.self.users.cxsma;
  homes.cxsma = inputs.self.homes.cxsma;
}