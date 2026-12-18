# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.soularr = {
        enable = lib.mkEnableOption "services.soularr";
    };

    config = lib.mkIf config.modules.services.soularr.enable {

        virtualisation.oci-containers.containers.soularr = {
            image = "mrusse08/soularr:latest";
            autoStart = true;

            environmentFiles = [
                "/var/lib/soularr/secrets.env"
            ];

            environment = {
                LIDARR_URL = "https://127.0.0.1:8686";
                SLSKD_URL = "https://127.0.0.1:5030";
                RUN_INTERVAL = "900";
                TZ = "America/Los_Angeles";
            };
            
            volumes = [
                "/var/lib/soularr:/data"
                "/var/lib/media/downloads:/downloads"
            ];
        };

    };
}
