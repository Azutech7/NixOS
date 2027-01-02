# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.cyberchef = {
        enable = lib.mkEnableOption "services.cyberchef";
    };

    config = lib.mkIf config.modules.services.cyberchef.enable {

        services.caddy.virtualHosts = {

            "cyberchef.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }

                @disallowed not method GET HEAD
                respond @disallowed 405

                header {
                    X-Content-Type-Options "nosniff"
                    Referrer-Policy "strict-origin-when-cross-origin"
                    -Server
                }

                root * ${pkgs.cyberchef}/share/cyberchef
                file_server
            '';

        };

    };
}
