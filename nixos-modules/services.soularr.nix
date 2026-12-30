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

            environment = {
                LIDARR_URL = "https://127.0.0.1:8686";
                SLSKD_URL = "https://127.0.0.1:5030";
                RUN_INTERVAL = "900";
                TZ = "America/Los_Angeles";
            };

            environmentFiles = [
                config.sops.templates."services/soularr/secrets.env".path
            ];
            
            volumes = [
                "/var/lib/soularr:/data"
                "/var/lib/media/downloads:/downloads"
            ];
        };

        sops = {
            secrets = {
                "services/soularr/LIDARR_API_KEY" = {};
                "services/soularr/SLSKD_API_KEY" = {};
            };

            templates."services/soularr/secrets.env" = {
                content = ''
                    LIDARR_API_KEY=${config.sops.placeholder."services/soularr/LIDARR_API_KEY"}
                    SLSKD_API_KEY=${config.sops.placeholder."services/soularr/SLSKD_API_KEY"}
                '';

                restartUnits = [ "docker-soularr.service" ];
            };
        };

    };
}
