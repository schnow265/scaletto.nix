{ lib, ... }:
{
  flake.lib.listNixFiles =
    {
      dir,
      exclude ? [ "default.nix" ],
    }:
    let
      files = lib.filterAttrs (
        name: type: type == "regular" && lib.hasSuffix ".nix" name && !(lib.elem name exclude)
      ) (builtins.readDir dir);
    in
    lib.mapAttrsToList (name: _: dir + "/${name}") files;
}
