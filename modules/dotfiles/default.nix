{ config, lib, ... }:

let
  username = config.primaryUser.username;
  home = config.users.users.${username}.home;
  sourceRoot = ./home;

  discoveredFiles = map (path: lib.removePrefix "./" (lib.path.removePrefix sourceRoot path)) (
    lib.filesystem.listFilesRecursive sourceRoot
  );

in
{
  home-manager.users.${username} =
    { config, ... }:

    let
      dotfilesDir = builtins.getEnv "DOTFILES_DIR";
      repoRoot = if dotfilesDir != "" then dotfilesDir else "${home}/personal/nixos";

      relativeFiles = discoveredFiles;
    in
    {
      home.file = lib.genAttrs relativeFiles (relativePath: {
        force = true;
        source = config.lib.file.mkOutOfStoreSymlink "${repoRoot}/modules/dotfiles/home/${relativePath}";
      });
    };
}
