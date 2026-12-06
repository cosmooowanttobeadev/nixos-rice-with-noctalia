
{
  description = "NixOS with Walker, HyprMod and MangoWC";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    walker.url = "github:abenz1267/walker";

    hyprmod.url = "github:BlueManCZ/hyprmod";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, walker, hyprmod, mangowm, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs;
        };

        modules = [
          ./configuration.nix

          {
            environment.systemPackages = [
              walker.packages.${system}.default
              hyprmod.packages.${system}.default
            ];
          }
        ];
      };
    };
}

