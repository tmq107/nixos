{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  programs.niri.enable = true;
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };
  environment.systemPackages = with pkgs; [
    soteria
    wl-clipboard
  ];

  home-manager.users.${username}.gtk = {
    enable = true;
    colorScheme = "dark";
  };
}
