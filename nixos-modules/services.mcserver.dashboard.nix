# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.mcserver.dashboard = {
        enable = lib.mkEnableOption "services.mcserver.dashboard";
    };

    config = lib.mkIf config.modules.services.mcserver.dashboard.enable {

        virtualisation.oci-containers.backend = "docker";

        virtualisation.oci-containers.containers.mcserver-dashboard = {
            image = "itzg/rcon:latest";
            autoStart = true;

            extraOptions = [
                "--network=host"
            ];

            environment = {
                RWA_ADMIN = "TRUE";
                RWA_RCON_HOST = "127.0.0.1";
                RWA_RCON_PORT = "25575";
                RWA_GAME = "minecraft";
                RWA_SERVER_NAME = "NeoForge 1.21.1";
                RWA_WEB_RCON = "FALSE";
                RWA_WEBSOCKET_URL_SSL = "wss://mcrcon.azutech.cc/ws";
            };

            environmentFiles = [
                "/var/lib/mcserver/rcon-admin.env"
            ];

            volumes = [
                "/var/lib/mcserver/rcon-db:/opt/rcon-web-admin/db"
            ];
        };

        services.caddy.virtualHosts = {

            "mcrcon.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy /ws http://127.0.0.1:4327
                reverse_proxy http://127.0.0.1:4326
            '';

        };
    };
}