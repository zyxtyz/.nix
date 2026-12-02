{
  description = "zyxtyz nixos config ";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager.url = "github:nix-community/home-manager";
    stylix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:danth/stylix";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    liner = {
      url = "github:zyxtyz/desktop?ref=main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-apex = {
      url = "github:zyxtyz/nix-apex";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    musnix = {
      url = "github:musnix/musnix";

    };
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      stylix,
      zen-browser,
      nixvim,
      liner,
      nix-apex,
      musnix,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      settings = import ./settings.nix { };
      args = {
        inherit system;
        inherit inputs;
        inherit settings;
      };
    in
    {

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = args;
        modules = [
          ./src/configuration.nix
          inputs.home-manager.nixosModules.home-manager
          inputs.stylix.nixosModules.stylix
          inputs.nixvim.nixosModules.nixvim
          inputs.musnix.nixosModules.musnix

          {
            home-manager = {
              sharedModules = [

              ];

              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";
              extraSpecialArgs = args;

            };
          }
        ];
      };
    };
}
