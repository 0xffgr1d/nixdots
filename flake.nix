{
  
  description = "My Flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, home-manager }: {
    nixosConfigurations.admin-vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
	home-manager.nixosModules.default {
	  home-manager = {
	    useGlobalPkgs = true;
	    useUserPackages = true;
	    users.asantiago = ./config/nixfiles/home.nix;
	  };
	}
      ];
    };
  };
  
}
