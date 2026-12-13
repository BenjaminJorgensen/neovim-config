{
  description = "Benjamin's Neovim Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      homeModules.default = { pkgs, config, ... }: {
        home.packages = with pkgs; [
          neovim
          git
          fzf
          ripgrep
          fd

          # LSP
          lua-language-server
          nixd

          # Formating
          nixfmt

          # Tree sitter
          gcc
          tree-sitter
        ];

        # Symlink the directory into the Nix Store, then map it to ~/.config/nvim
        xdg.configFile."nvim".source =
          config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/neovim-config";

        home.sessionVariables = {
          EDITOR = "nvim";
          VISUAL = "nvim";
        };
      };
    };
}
