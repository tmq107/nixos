{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [
      # aws query like sql query
      steampipe

      # Rust
      rustc
      cargo

      # Zig
      zig
      zls
    ];
  };

}
