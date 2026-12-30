{
  inputs = {
    modules.url = "github:speelbarrow/nix/26.11";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.11-darwin";
    nix-darwin = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/release-26.11";
    };

  };

  outputs =
    inputs@{
      modules,
      home-manager,
      nix-darwin,
      ...
    }:
    let
      stateVersion = "26.11";
    in
    {
      configuration = nix-darwin.lib.darwinSystem {
        modules = [
          modules.outputs.configuration
          ({ ... }: {
            nixpkgs = {
              config.allowUnfree = true;
              system = "aarch64-darwin";
            };
          })
          home-manager.darwinModules.home-manager
          {
            users.users.speelbarrow.home = "/Users/speelbarrow";
            home-manager = modules.outputs.home-manager {
              full = true;
              inherit stateVersion;
            };
          }
        ];
        specialArgs = { inherit inputs stateVersion; };
      };
    };
}
