let
  cacheSettings = {
    extra-substituters = [
      "https://cache.numtide.com"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };
in
{
  description = "NixOS";

  nixConfig = cacheSettings;

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-26.11";
    };
    nixpkgs-unstable = {
      url = "github:nixos/nixpkgs/nixpkgs-unstable";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
    };
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      disko,
      home-manager,
      nixos-wsl,
      llm-agents,
      ...
    }:
    let
      systemModules = [
        disko.nixosModules.disko
        ./base
        home-manager.nixosModules.home-manager
        {
          nixpkgs.overlays = [
            (final: prev: {
              unstable = import nixpkgs-unstable {
                inherit (prev.stdenv.hostPlatform) system;
                config = prev.config;
              };
              llm-agents = llm-agents.packages.${prev.stdenv.hostPlatform.system};
              sofka = prev.callPackage ./packages/sofka.nix { };
            })
          ];
        }
      ];

      baseModules = systemModules ++ [
        ./modules/dotfiles
        ./modules/cli
        ./modules/neovim
      ];
    in
    {
      nixosConfigurations = {
        wsl = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit cacheSettings; };
          modules = baseModules ++ [
            nixos-wsl.nixosModules.default
            ./hosts/wsl
            ./modules/work/tecalliance
            ./modules/work/playground
            ./modules/cloud
            ./modules/dev
            ./modules/agent
            ./modules/incus
            ./modules/desktop/kitty.nix
          ];
        };
        hp15a = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit cacheSettings; };
          modules = baseModules ++ [
            ./hosts/hp15a/hardware-configuration.nix
            ./hosts/hp15a
            ./modules/desktop
            ./modules/games
          ];
        };
        t90plus = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit cacheSettings; };
          modules = baseModules ++ [
            ./hosts/t90plus
            ./modules/disk
            ./modules/cloud
            ./modules/dev
            ./modules/agent
            ./modules/incus
            ./modules/t3code
          ];
        };

        t90plus-install = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit cacheSettings; };
          modules = systemModules ++ [
            ./hosts/t90plus
            ./modules/disk
          ];
        };
      };
    };
}
