{ inputs, lib, src, ... }: {
  options.outputs.nixosConfigurations = lib.mkOption {
    type = let deep = lib.types.either (lib.types.lazyAttrsOf deep) lib.types.raw in deep;
    default = let dir = src + /nixosConfigurations; defaultArgs = { inherit inputs lib src; }; in dir
      |> lib.filesystem.listFilesRecursive
      |> lib.map (path: path
        |> lib.path.removePrefix dir
        |> lib.removeSuffix ".nix"
        |> lib.path.subpath.components
        |> lib.flip lib.setAttrByPath path)
      |> lib.foldl lib.recursiveUpdate {}
      |> lib.mapAttrsRecursive (components: path: (import path defaultArgs) |>
          { specialArgs ? {}
          , modules ? []
          , nixosModules ? []
          , hosts ? []
          , users ? {}
          , homes ? {}
          , homeModules ? {}
          }: lib.nixosSystem {
            specialArgs = defaultArgs // specialArgs;
            modules = modules
              ++ (nixosModules |> lib.toList)
              ++ (hosts |> lib.toList)
              ++ (users |> lib.mapAttrsToList (user: paths: { imports = lib.map (path: args: { users.users.${user} = let f = import path; in if lib.isFunction f then f (defaultArgs // specialArgs // args) else f; }) (paths |> lib.toList); }))
              ++ (homes |> lib.mapAttrsToList (user: paths: { home-manager.users.${user}.imports = (paths |> lib.toList); }))
              ++ (homeModules |> lib.mapAttrsToList (user: paths: { home-manager.users.${user}.imports = (paths |> lib.toList); }));
          });
  };
}