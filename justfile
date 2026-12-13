set dotenv-load := false

# List available recipes
default:
    just --list

# Build a host configuration without activating it; runs preflight checks
build host:
    ./scripts/build.py build {{host}}

# Build and activate a host configuration; prompts before switching
switch host:
    ./scripts/build.py switch {{host}}

# Destroy, format, and mount host disks using Disko
disko host:
    sudo nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko#disko -- \
        --mode destroy,format,mount \
        --flake '.#{{host}}'

# Install selected NixOS host to /mnt
install host:
    sudo nixos-install \
        --flake '.#{{host}}' \
        --root /mnt \
        --option build-dir /mnt/nix-build-tmp

# Format Nix files with nixfmt-tree
fmt:
    nix run nixpkgs#nixfmt-tree

# Evaluate and check flake outputs
check:
    nix flake check

# Update all flake inputs and refresh Sofka package version
update:
    nix flake update
    python3 scripts/update-sofka.py

# Refresh Sofka package version and hash
update-sofka:
    python3 scripts/update-sofka.py

# Update one named flake input
update-input input:
    nix flake update {{input}}

# Delete old Nix generations immediately
clean:
    nix-collect-garbage --delete-old --log-format bar
