{ lib, ... }:
{ specialArgs ? {}
, modules ? []
, nixosModules ? []
, hosts ? []
, users ? {}
, homes ? {}
, homeModules ? {}
}: lib.nixosSystem {
  inherit specialArgs;
  modules = modules
    ++ (nixosModules |> lib.toList)
    ++ (hosts |> lib.toList)
    ++ (users |> lib.mapAttrsToList (user: paths: { imports = map (path: args: { users.users.${user} = let f = import path; in if lib.isFunction f then f args else f; }) (paths |> lib.toList); }))
    ++ (homes |> lib.mapAttrsToList (user: imports: { home-manager.users.${user}.imports = (imports |> lib.toList); }))
    ++ (homeModules |> lib.mapAttrsToList (user: imports: { home-manager.users.${user}.imports = (imports |> lib.toList); }));
}