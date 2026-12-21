# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.suwayomi = {
        enable = lib.mkEnableOption "services.suwayomi";
    };

    config = lib.mkIf config.modules.services.suwayomi.enable {

        services.suwayomi-server = {
            enable = true;

            openFirewall = false;
            dataDir = "/var/lib/suwayomi";

            settings = {

                server = {
                    ip = "127.0.0.1";
                    port = 4567;

                    downloadAsCbz = true;

                    extensionRepos = [
                        "https://raw.githubusercontent.com/keiyoushi/extensions/repo/index.min.json"
                        "https://raw.githubusercontent.com/suwayomi/tachiyomi-extension/repo/index.min.json"
                    ];

                    basicAuthEnabled = true;
                    basicAuthUsername = "Azutech";
                    basicAuthPasswordFile = "/var/lib/suwayomi/authpass.secret";
                };

            };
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
