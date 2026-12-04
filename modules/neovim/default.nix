{ config, pkgs, ... }:

let
  username = config.primaryUser.username;
in
{
  users.users.${username} = {
    packages = with pkgs; [
      # editor
      neovim

      # lsp with many languages
      pyright
      lua-language-server
      typescript-language-server
      yaml-language-server
      gopls
      rust-analyzer
      terraform-ls
      markdown-oxide

      # formatters and Treesitter parser compiler
      alejandra
      black
      prettier
      stylua
      tree-sitter

      # markdown support
      mdterm
      zk

      # diff file changes with git local or PR
      hunk
    ];
  };
}
