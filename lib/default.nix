lib:
if lib ? extend
then lib.extend (new: old:
  (lib.evalModules {
    specialArgs = { inherit lib new old; };
    modules = lib.filesystem.listFilesRecursive ./. ++ [
      { options.lib = lib.mkOption { type = lib.types.anything; }; }
    ];
  }).config.lib)
else {}
