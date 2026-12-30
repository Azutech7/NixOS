# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
	options.modules.common.security.sops = {
        enable = lib.mkEnableOption "common.security.sops";
    };

	config = lib.mkIf config.modules.common.security.sops.enable {

        warnings = lib.optional (!builtins.pathExists ../../../hosts/${config.networking.hostName}/secrets.yaml) 
            "Missing hosts/${config.networking.hostName}/secrets.yaml — skipping host sops-nix setup (create it with `sudo sops-edit-host` and run `git add`).";

        sops = lib.mkIf (builtins.pathExists ../../../hosts/${config.networking.hostName}/secrets.yaml) {
            defaultSopsFile = ../../../hosts/${config.networking.hostName}/secrets.yaml;
            defaultSopsFormat = "yaml";
            age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
        };

        environment.systemPackages = [
            (pkgs.writeShellScriptBin "sops-edit-host" ''
                if [ "$EUID" -ne 0 ]; then
                    echo "Error: run with sudo" >&2
                    exit 1
                fi
                export EDITOR="${pkgs.micro}/bin/micro"
                export SOPS_AGE_KEY="$(${pkgs.ssh-to-age}/bin/ssh-to-age -private-key -i /etc/ssh/ssh_host_ed25519_key)"
                exec ${pkgs.sops}/bin/sops "''${1:-hosts/${config.networking.hostName}/secrets.yaml}"
            '')
        ];

    };
}
