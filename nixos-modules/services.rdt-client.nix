# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.rdt-client = {
        enable = lib.mkEnableOption "services.rdt-client";
    };

    config = lib.mkIf config.modules.services.rdt-client.enable {

        virtualisation.oci-containers.containers.rdt-client = {
            image = "rogerfar/rdtclient:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:6500:6500"\
            ];

            environment = {
                PUID = "1000";
                PGID = "1000";
                TZ = "America/Los_Angeles";
            };
            
            volumes = [
                "/var/lib/rdtclient/config:/data/db"
                "/var/lib/media/downloads:/data/downloads"
            ];
        };

    };
}
