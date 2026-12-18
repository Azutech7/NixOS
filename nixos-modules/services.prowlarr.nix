# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.prowlarr = {
        enable = lib.mkEnableOption "services.prowlarr";
    };

    config = lib.mkIf config.modules.services.prowlarr.enable {

        virtualisation.oci-containers.containers.prowlarr = {
            image = "lscr.io/linuxserver/prowlarr:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:9696:9696"
            ];

            environment = {
                PUID = "1000";
                PGID = "1000";
                TZ = "America/Los_Angeles";
            };
            
            volumes = [
                "/var/lib/prowlarr/config:/config"
            ];
        };

    };
}
