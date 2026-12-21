# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.it-tools = {
        enable = lib.mkEnableOption "services.it-tools";
    };

    config = lib.mkIf config.modules.services.it-tools.enable {

        services.caddy.virtualHosts = {

            "it-tools.azutech.cc".extraConfig = ''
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

                root * ${pkgs.it-tools}/share/it-tools
                try_files {path} /index.html
                file_serve
            '';

        };

    };
}
