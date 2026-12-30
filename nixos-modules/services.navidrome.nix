# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.navidrome = {
        enable = lib.mkEnableOption "services.navidrome";
    };

    config = lib.mkIf config.modules.services.navidrome.enable {

        virtualisation.oci-containers.containers.navidrome = {
            image = "deluan/navidrome:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:4533:4533"
            ];

            environment = {
                ND_SCANSCHEDULE = "1h";
                ND_LOGLEVEL = "info";
                ND_MUSICFOLDER = "/music";
            };

            volumes = [
                "/var/lib/navidrome/data:/data"
                "/var/lib/media/music:/music:ro"
            ];
            
            environmentFiles = [
                config.sops.templates."services/navidrome/secrets.env".path
            ];
        };

        services.caddy.virtualHosts = {

            "navidrome.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:4533
            '';

        };

        sops = {
            secrets = {
                "services/navidrome/ND_LASTFM_APIKEY" = {};
                "services/navidrome/ND_LASTFM_SECRET" = {};
            };

            templates."services/navidrome/secrets.env" = {
                content = ''
                    ND_LASTFM_APIKEY=${config.sops.placeholder."services/navidrome/ND_LASTFM_APIKEY"}
                    ND_LASTFM_SECRET=${config.sops.placeholder."services/navidrome/ND_LASTFM_SECRET"}
                '';

                restartUnits = [ "docker-navidrome.service" ];
            };
        };

    };
}
