# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.docker = {
        enable = lib.mkEnableOption "services.docker";
    };
    
    config = lib.mkIf config.modules.services.docker.enable {

        virtualisation.docker = {
            enable = true;
            daemon.settings = {
                # Forces all containers on the default bridge to use loop-protection
                bridge = "docker0";
                "storage-driver" = "overlay2";
            };
        };

        networking.firewall.trustedInterfaces = [
            "docker0"
        ];

    };
}


