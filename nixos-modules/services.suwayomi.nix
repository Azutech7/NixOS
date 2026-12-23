# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.suwayomi = {
        enable = lib.mkEnableOption "services.suwayomi";
    };

    config = lib.mkIf config.modules.services.suwayomi.enable {

        virtualisation.oci-containers.containers.suwayomi = {
            image = "ghcr.io/suwayomi/suwayomi-server:stable";
            autoStart = true;

            ports = [
                "127.0.0.1:4567:4567"
            ];

            environment = {
                TZ = "America/Los_Angeles";
                DOWNLOAD_AS_CBZ = "true";

                AUTH_MODE = "ui_login"; # Supported Options: none, basic_auth, ui_login 
                AUTH_USERNAME = "Azutech";
                AUTH_PASSWORD_FILE = "/home/suwayomi/.local/share/Tachidesk/authpass.secret";

                EXTENSION_STORES = ''["https://github.com/keiyoushi/extensions/raw/repo/index.pb"]'';

                FLARESOLVERR_ENABLED = "true";
                FLARESOLVERR_URL = "http://172.17.0.1:8191";
            };

            volumes = [
                "/var/lib/suwayomi:/home/suwayomi/.local/share/Tachidesk"
            ];
        };

        services.caddy.virtualHosts = {

            "suwayomi.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:4567
            '';

        };

    };
}
