# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
	options.modules.sops = {
        enable = lib.mkEnableOption "sops";
    };

	config = lib.mkIf config.modules.sops.enable {

        warnings = lib.optional (!builtins.pathExists ../../../users/${config.home.username}/secrets.yaml) 
            "Missing users/${config.home.username}/secrets.yaml — skipping user sops-nix setup (create it with `sops-edit-user` and run `git add`).";

        sops = lib.mkIf (builtins.pathExists ../../../users/${config.home.username}/secrets.yaml) {
            defaultSopsFile = ../../../users/${config.home.username}/secrets.yaml;
            defaultSopsFormat = "yaml";
            age.sshKeyPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
        };

        home.packages = [
            (pkgs.writeShellScriptBin "sops-edit-user" ''
                if [ "$EUID" -eq 0 ]; then
                    echo "Error: do not run as root" >&2
                    exit 1
                fi
                export EDITOR="${pkgs.micro}/bin/micro"
                export SOPS_AGE_KEY="$(${pkgs.ssh-to-age}/bin/ssh-to-age -private-key -i "${config.home.homeDirectory}/.ssh/id_ed25519")"
                exec ${pkgs.sops}/bin/sops "''${1:-users/${config.home.username}/secrets.yaml}"
            '')
        ];

    };
}
