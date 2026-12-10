lib:
if lib ? extend
then lib.extend (new: old:
  (old.evalModules {
    specialArgs = { inherit new old; };
    modules = old.filesystem.listFilesRecursive ./. ++ [
      { options.lib = old.mkOption { type = old.types.anything; }; }
    ];
  }).config.lib)
else {}
