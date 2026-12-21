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
            package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.suwayomi-server;

            openFirewall = false;
            dataDir = "/var/lib/suwayomi";

            settings = {

                server = {
                    ip = "127.0.0.1";
                    port = 4567;

                    downloadAsCbz = true;

                    extensionRepos = [
                        "https://github.com/keiyoushi/extensions/raw/repo/index.pb"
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
