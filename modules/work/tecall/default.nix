{ config, pkgs, ... }:

let
  username = config.primaryUser.username;

  azureDevopsMcp = pkgs.writeShellScriptBin "azure-devops-mcp" ''
    export LD_LIBRARY_PATH="${
      pkgs.lib.makeLibraryPath [
        pkgs.libsecret
        pkgs.glib
      ]
    }"

    exec ${pkgs.nodejs}/bin/npx \
      -y @azure-devops/mcp "$@"
  '';
in
{
  users.users.${username} = {
    packages = with pkgs; [
      (azure-cli.withExtensions [
        azure-cli-extensions.azure-devops
      ])

      azureDevopsMcp

      libsecret
      glib
      pre-commit
      kiro-cli
      gitleaks
    ];
  };
}
