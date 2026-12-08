{
  description = "taiyme/dotfiles";

  nixConfig = {
    extra-substituters = [
      "https://nix-cache.taiy.me"
    ];
    extra-trusted-public-keys = [
      "nix-cache.taiy.me:Wv1ThvtQj0/bCIgCGYqWgRb49VGUuFmWtpUcc8Oqi+E="
    ];
  };

  outputs =
    inputs@{
      import-tree,
      flake-parts,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      debug = true;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      imports = [ (import-tree ./modules) ];
    };

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";
    };

    # nixpkgs-unstable = {
    #   url = "github:nixos/nixpkgs/nixpkgs-unstable";
    # };

    # TODO: nixpkgs 26.05 の VS Code が v1.123 になったら、nvim を 26.05 に戻す
    # SEE: https://github.com/neovim/neovim/issues/38651
    nixpkgs-nvim-v0_11_6 = {
      url = "github:nixos/nixpkgs/fda6b0917a502c8198ef2de613dbad0efa411dca";
    };

    # TODO: nixpkgs 26.05 に gh-actions-lock が無い
    nixpkgs-gh-actions-lock-v0_5_1 = {
      url = "github:nixos/nixpkgs/d629eab9bfaa6ea6a36250f1d1f9f97830766431";
    };

    import-tree = {
      url = "github:vic/import-tree";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    brew-api = {
      url = "github:batteredbunny/brew-api";
      flake = false;
    };

    brew-nix = {
      url = "github:batteredbunny/brew-nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nix-darwin.follows = "nix-darwin";
      inputs.brew-api.follows = "brew-api";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };

    catppuccin = {
      url = "github:catppuccin/nix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
