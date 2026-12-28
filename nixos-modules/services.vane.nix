# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.vane = {
        enable = lib.mkEnableOption "services.vane";
    };

    config = lib.mkIf config.modules.services.vane.enable {

        virtualisation.oci-containers.containers.vane = {
            image = "itzcrazykns1337/vane:slim-latest";
            autoStart = true;

            ports = [
                "127.0.0.1:3888:3888"
            ];

            environment = {
                SEARXNG_API_URL = "http://172.17.0.1:8888";
                PORT = "3888";
                HOSTNAME = "0.0.0.0";
            };

            volumes = [
                "/var/lib/vane:/home/vane/data"
            ];
        };

        services.caddy.virtualHosts = {

            "ai.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:3888                
            '';

        };

    };
}
