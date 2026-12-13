# NixOS configuration

NixOS flake configuration for WSL, laptop, and local cluster machines.

## Repository structure

```text
.
├── flake.nix                 # Flake entrypoint and host definitions
├── base/                     # Shared NixOS and Home Manager configuration
├── hosts/                    # Host-specific configuration
│   ├── wsl/
│   ├── hp15a/
│   └── ....
├── modules/                  # Reusable system and user modules
│   ├── agent/                # AI agent tools
│   ├── cli/                  # CLI tools
│   ├── cloud/                # Cloud tools
│   ├── desktop/              # KDE, audio, input method
│   │   └── browser/          # Firefox configuration
│   ├── dev/                  # Development tools
│   ├── disk/                 # Disko configuration
│   ├── dotfiles/             # Home Manager dotfile symlinks
│   │   └── home/             # User dotfiles and config files
│   ├── ....
├── notes/                    # Personal notes
├── scripts/                  # Helper scripts
│   └── build.py              # nh rebuild wrapper and preflight checks
├── justfile                  # Common commands
└── flake.lock                # Locked flake inputs
```

## Build and install

The configuration installs `nh` and `just`. To bootstrap tools on a fresh system:

```bash
nix-shell -p git just gnumake neovim disko python3
```

Build a host configuration without activating it, or switch to it with confirmation:

```bash
just build wsl
just switch wsl
```

The wrapper checks these files, passes `DOTFILES_DIR` for impure flake evaluation, and invokes `nh os build` or `nh os switch` (`switch` prompts before activation):

```text
~/.config/sops/age/keys.txt
~/.ssh/id_ed25519
~/.ssh/id_ed25519.pub
```

Fresh `t90plus` installation:

```bash
just disko t90plus-install
just install t90plus-install
just switch t90plus
```

Update all flake inputs:

```bash
just update
```

Update one flake input:

```bash
just update-input nixpkgs
```

Format Nix files:

```bash
just fmt
```

Clean old Nix generations:

```bash
just clean
```

Running `just` lists available recipes.

NixOS also runs automatic garbage collection weekly, deleting generations older than seven days. The `just clean` recipe performs an immediate `nix-collect-garbage --delete-old` cleanup.

## Dotfiles

User dotfiles live under:

```text
modules/dotfiles/home/
```

Home Manager creates out-of-store symlinks into this directory. Add files there, then build and switch:

```bash
just build wsl
just switch wsl
```

Keep private keys and other secrets outside the repository. The SOPS age key and SSH keys are checked by `scripts/build.py`, but are not copied into the NixOS configuration.

## Acknowledgements
- [khuedoan/dotfiles](https://github.com/khuedoan/dotfiles)
- [voidarc/nvim](https://git.voidarc.co.uk/voidarc/nvim)
