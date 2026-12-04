{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [
      # cat alternative
      bat

      # monitoring
      btop
      lsof
      duf
      witr

      # find file or grep
      fzf
      fd
      ripgrep

      # github cli
      gh

      # fastfetch
      zoxide
      fastfetch

      # automation taskfile
      go-task

      # password manager
      gopass

      # zsh support
      zsh-completions

      # secret encryption
      sops
      age

      # jq / yq support
      jq
      yq-go
      fx

      # docker support tool
      docker-compose
      dive

      # file explorer
      yazi

      # send file
      ffsend

      # systemctl tui
      systemctl-tui

      # ssh private tool
      tailscale
    ];
  };
}
