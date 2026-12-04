{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [

      # aws cli support
      awscli2
      ssm-session-manager-plugin
      granted

      # kubernetes
      sofka
      kubectl
      (wrapHelm kubernetes-helm {
        plugins = with kubernetes-helmPlugins; [
          helm-diff
        ];
      })
      kustomize
      k3d
      oras

      # IAC tool
      tenv
      unstable.graphviz
    ];
  };
}
