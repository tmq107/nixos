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
      inetutils

      # find file or grep
      fzf
      fd
      ripgrep

      # github cli
      gh

      # fastfetch
      zoxide
      fastfetch

      # password manager
      gopass
      git-credential-gopass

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
