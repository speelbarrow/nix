let
  stateVersion = "26.11";
in
{
  inputs = {
    modules.url = "github:speelbarrow/nix/${stateVersion}";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-${stateVersion}-darwin";
    nix-darwin = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-darwin/nix-darwin/nix-darwin-${stateVersion}";
    };
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/release-${stateVersion}";
    };

  };

  outputs =
    inputs@{
      modules,
      home-manager,
      nix-darwin,
      ...
    }:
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
