#!/usr/bin/env python3

import os
import shutil
import sys


REQUIRED_FILES = [
    "~/.config/sops/age/keys.txt",
    "~/.ssh/id_ed25519",
    "~/.ssh/id_ed25519.pub",
]

DEFAULT_NIX_ARGS = [
    "--",
    "--impure",
    "--option",
    "http-connections",
    "50",
]


def check_required_files() -> None:
    missing = [
        path for path in REQUIRED_FILES
        if not os.path.isfile(os.path.expanduser(path))
    ]

    if missing:
        print("Missing required files:", file=sys.stderr)
        for path in missing:
            print(f"  {os.path.expanduser(path)}", file=sys.stderr)
        print("Please update it later")


def main() -> None:
    check_required_files()

    if shutil.which("nh") is None:
        raise SystemExit("Error: nh not found")
    if len(sys.argv) != 2:
        raise SystemExit("Usage: scripts/build.py <host>")

    host = sys.argv[1]
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    os.environ["DOTFILES_DIR"] = repo_root
    os.environ["NH_PRESERVE_ENV"] = "1"

    command = ["nh", "os", "switch", "--ask"]
    command.extend([
        repo_root,
        "-H",
        host,
        *DEFAULT_NIX_ARGS,
    ])

    os.execvpe(command[0], command, os.environ)


if __name__ == "__main__":
    main()
