{
  inputs.nixvim.url = "github:nix-community/nixvim/nixos-26.11";
  outputs = { nixvim, ... }: {
    configuration = import ./configuration.nix;
    home-manager = { full ? false, stateVersion }: {
      extraSpecialArgs = { inherit full nixvim stateVersion; };
      useUserPackages = true;
      users.speelbarrow = import ./home.nix;
    };
  };
}
