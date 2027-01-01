# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{
    description = "Azutech NixOS Rice";

    nixConfig = {
        extra-substituters = [
            "https://nix-community.cachix.org"
            "https://hyprland.cachix.org"
            "https://noctalia.cachix.org"
            "https://nvf.cachix.org"
        ];
        extra-trusted-public-keys = [
            "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
            "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
            "nvf.cachix.org-1:GMQWiUhZ6ux9D5CvFFMwnc2nFrUHTeGaXRlVBXo+naI="
        ];
    };

    inputs = {
        # NixOS
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

        # Home Manager
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # Sops-Nix
        sops-nix = {
            url = "github:Mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # Git-Hooks <- For future
        # git-hooks = {
        #     url = "github:cachix/git-hooks.nix";
        #     inputs.nixpkgs.follows = "nixpkgs";
        # };

        # Modules
        hyprland.url = "github:hyprwm/Hyprland";
        noctalia.url = "github:noctalia-dev/noctalia";
        noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
        umbriel.url = "github:noctalia-dev/umbriel";
        luciole.url = "github:noctalia-dev/luciole";
        nvf.url = "github:notashelf/nvf";
        nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
        nix-vscode-extensions = {
            url = "github:nix-community/nix-vscode-extensions";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, ... }@inputs: {

        formatter = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (
            system: nixpkgs.legacyPackages.${system}.alejandra
        );

        #####################
        #### HOSTS BEGIN ####
        #####################

        /* TEMPLATE
        nixosConfigurations.<HOST_NAME> = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            specialArgs = { inherit inputs; }; 

            modules = [
                ./hosts/<HOST_NAME>/config.nix
                
                ./nixos-modules/manifest.nix

                { networking.hostName = nixpkgs.lib.mkForce "<HOST_NAME>"; }

                home-manager.nixosModules.home-manager
                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;

                    home-manager.extraSpecialArgs = { inherit inputs; };

                    home-manager.sharedModules = [
                        ./home-modules/manifest.nix
                    ];

                    home-manager.users = {
                        <USER_NAME> = {
                            imports =  [./users/<USER_NAME>/config.nix];
                            home.username = inputs.nixpkgs.lib.mkForce "<USER_NAME>";
                            home.homeDirectory = inputs.nixpkgs.lib.mkForce "/home/<USER_NAME>";
                            home.stateVersion = inputs.nixpkgs.lib.mkForce "25.11";
                        };
                    };
                }
            ];
        };
        */

        nixosConfigurations.tyche = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            specialArgs = { inherit inputs; }; 

            modules = [
                ./hosts/tyche/config.nix
                
                ./nixos-modules/manifest.nix

                { networking.hostName = nixpkgs.lib.mkForce "tyche"; }

                home-manager.nixosModules.home-manager
                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;

                    home-manager.extraSpecialArgs = { inherit inputs; };

                    home-manager.sharedModules = [
                        ./home-modules/manifest.nix
                    ];

                    home-manager.users = {
                        azutech = {
                            imports =  [./users/azutech/config.nix];
                            home.username = inputs.nixpkgs.lib.mkForce "azutech";
                            home.homeDirectory = inputs.nixpkgs.lib.mkForce "/home/azutech";
                            home.stateVersion = inputs.nixpkgs.lib.mkForce "25.11";
                        };
                    };
                }
            ];
        };

        nixosConfigurations.atlas = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            specialArgs = { inherit inputs; }; 

            modules = [
                ./hosts/atlas/config.nix
                
                ./nixos-modules/manifest.nix

                { networking.hostName = nixpkgs.lib.mkForce "atlas"; }

                home-manager.nixosModules.home-manager
                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;

                    home-manager.extraSpecialArgs = { inherit inputs; };

                    home-manager.sharedModules = [
                        ./home-modules/manifest.nix
                    ];

                    home-manager.users = {
                        server-manager = {
                            imports =  [./users/server-manager/config.nix];
                            home.username = inputs.nixpkgs.lib.mkForce "server-manager";
                            home.homeDirectory = inputs.nixpkgs.lib.mkForce "/home/server-manager";
                            home.stateVersion = inputs.nixpkgs.lib.mkForce "25.11";
                        };
                    };
                }
            ];
        };

        nixosConfigurations.sambar = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            specialArgs = { inherit inputs; }; 

            modules = [
                ./hosts/sambar/config.nix
                
                ./nixos-modules/manifest.nix

                { networking.hostName = nixpkgs.lib.mkForce "sambar"; }

                home-manager.nixosModules.home-manager
                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;

                    home-manager.extraSpecialArgs = { inherit inputs; };

                    home-manager.sharedModules = [
                        ./home-modules/manifest.nix
                    ];

                    home-manager.users = {
                        azutech = {
                            imports =  [./users/azutech/config.nix];
                            home.username = inputs.nixpkgs.lib.mkForce "azutech";
                            home.homeDirectory = inputs.nixpkgs.lib.mkForce "/home/azutech";
                            home.stateVersion = inputs.nixpkgs.lib.mkForce "25.11";
                        };
                    };
                }
            ];
        };

        ###################
        #### HOSTS END ####
        ###################

    };
}
