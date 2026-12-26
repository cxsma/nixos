{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw; in deep;
    default = let dir = src + /nixosConfigurations; defaultArgs = { inherit inputs lib src; }; in dir
      |> lib.filesystem.listFilesRecursive
      |> lib.map (path: (let f = import path; in if lib.isFunction f then f defaultArgs else f) |> (
        { specialArgs ? {}
        , modules ? []
        , nixosModules ? []
        , hosts ? []
        , users ? {}
        , homes ? {}
        , homeModules ? {}
        }: let hostsAttrs = if lib.isAttrs hosts then hosts else { ${path |> builtins.baseNameOf |> lib.removeSuffix ".nix"} = hosts; }; in hostsAttrs |> lib.mapAttrs (host: hosts: lib.nixosSystem {
          specialArgs = defaultArgs
            // { inherit host; }
            // { hosts = lib.attrNames hostsAttrs; }
            // { users = lib.attrNames users; }
            // { homes = lib.attrNames homes; }
            // specialArgs;
          modules = modules
            ++ (nixosModules |> lib.toList)
            ++ (hosts |> lib.toList)
            ++ (users |> lib.mapAttrsToList (user: paths: { imports = lib.map (path: args: { users.users.${user} = let f = import path; in if lib.isFunction f then f ({ inherit user; } // args) else f; }) (paths |> lib.toList); }))
            ++ (homes |> lib.mapAttrsToList (user: paths: { home-manager.users.${user}.imports = (paths |> lib.toList); }))
            ++ (homeModules |> lib.mapAttrsToList (user: paths: { home-manager.users.${user}.imports = (paths |> lib.toList); }));
        })))
      |> lib.foldl lib.recursiveUpdate {};
  };
}