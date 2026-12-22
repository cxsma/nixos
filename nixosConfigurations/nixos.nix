{ inputs, ... }: {
  hosts = inputs.self.hosts.nixos;
  users.cxsma = inputs.self.users.cxsma;
  homes.cxsma = inputs.self.homes.cxsma;
}