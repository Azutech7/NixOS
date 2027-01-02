# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.removebg = {
        enable = lib.mkEnableOption "services.removebg";
    };

    config = lib.mkIf config.modules.services.removebg.enable {

        /*
        # MUST BE INITIALIZED FIRST:

        nix-shell -p git bun

        git clone https://github.com/opencoredev/bg0.git /var/lib/bg0
        cd /var/lib/bg0

        bun install --frozen-lockfile
        bun run build
        bun run --cwd apps/web build

        sudo chmod -R a+rX /var/lib/bg0

        # TO CHECK:

        ls /var/lib/bg0/apps/web/.output should produce:
            server/index.mjs
            public/
        */

        systemd.services.bg0 = {
            description = "BG0 Local Background Remover Web App";
            
            after = [
                "network.target"
            ];

            wantedBy = [
                "multi-user.target"
            ];

            environment = {
                NODE_ENV = "production";
                HOST = "127.0.0.1";
                PORT = "3010";
            };

            serviceConfig = {
                WorkingDirectory = "/var/lib/bg0/apps/web";
                ExecStart = "${pkgs.bun}/bin/bun run .output/server/index.mjs";
                Restart = "always";
                RestartSec = "5s";
                DynamicUser = true;
                ReadOnlyPaths = [
                    "/var/lib/bg0"
                ];
            };
        };

        services.caddy.virtualHosts = {

            "removebg.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }

                header {
                    Cross-Origin-Opener-Policy "same-origin"
                    Cross-Origin-Embedder-Policy "credentialless"
                }

                reverse_proxy 127.0.0.1:3010
            '';

        };

    };
}