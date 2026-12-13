{
  config,
  pkgs,
  lib,
  cacheSettings,
  ...
}:
let
  username = config.primaryUser.username;
in
{
  options.primaryUser.username = lib.mkOption {
    type = lib.types.str;
    description = "Local account username for this host.";
  };

  config = {
    users.users.${username} = {
      isNormalUser = true;
      extraGroups = [
        "docker"
        "libvirtd"
        "networkmanager"
        "tss"
        "video"
        "wheel"
      ];
      shell = pkgs.zsh;
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.${username} = {
        home = {
          stateVersion = "26.11";
        };
      };
    };

    networking = {
      networkmanager = {
        enable = true;
      };
      firewall = {
        checkReversePath = "loose";
      };
    };

    systemd = {
      services = {
        NetworkManager-wait-online = {
          enable = false;
        };
      };
    };

    time.timeZone = "Asia/Ho_Chi_Minh";

    i18n = {
      defaultLocale = "en_US.UTF-8";
    };

    programs.nh = {
      enable = true;
      flake = "/home/quanthai/personal/nixos";
    };

    nix = {
      settings = cacheSettings // {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        http-connections = 50;
      };
      optimise.automatic = true;
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
      };
    };

    # List packages installed in system profile.
    environment = {
      systemPackages = with pkgs; [
        # Core Utilities
        curl
        wget
        file
        git
        killall
        tmux
        tree
        unzip
        watch
        bind

        # Programming Languages
        python3
        gcc
        gnumake
        just
      ];
    };

    programs = {
      direnv = {
        enable = true;
        silent = true;
      };

      zsh = {
        enable = true;
        enableCompletion = true;
      };
    };

    virtualisation = {
      docker = {
        enable = true;
        enableOnBoot = true;
        autoPrune = {
          enable = false;
          flags = [
            "--all"
            "--volumes"
          ];
        };

        daemon.settings = {
          dns = [
            "1.1.1.1"
            "8.8.8.8"
          ];
        };
      };
    };

    system.stateVersion = "26.11";

  };
}
