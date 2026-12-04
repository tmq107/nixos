{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [
      # Go
      go

      # NPM
      bun
      nodejs
      typescript

      # Python
      uv

      # Linting
      yamlfmt

      # Postman terminal
      posting

      # github folder download
      ghgrab
    ];
  };
}
