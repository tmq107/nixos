{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [
      mgba
      azahar
    ];
  };
}
