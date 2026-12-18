# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.pdftools = {
        enable = lib.mkEnableOption "services.pdftools";
    };

    config = lib.mkIf config.modules.services.pdftools.enable {

        services.bentopdf = {
            enable = true;
            domain = "pdftools.azutech.cc";
            package = pkgs.bentopdf;
            caddy.enable = false;
        };

        services.caddy.virtualHosts = {

            "pdftools.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }

                @disallowed not method GET HEAD
                respond @disallowed 405

                header {
                    Cross-Origin-Opener-Policy "same-origin"
                    Cross-Origin-Embedder-Policy "require-corp"
                    X-Content-Type-Options "nosniff"
                    Referrer-Policy "strict-origin-when-cross-origin"
                    -Server
                }

                root * ${pkgs.bentopdf}
                try_files {path} /index.html
                file_server
            '';
            
        };

    };
}