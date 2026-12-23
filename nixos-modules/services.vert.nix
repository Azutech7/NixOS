# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.vert = {
        enable = lib.mkEnableOption "services.vert";
    };

    config = lib.mkIf config.modules.services.vert.enable {

        virtualisation.oci-containers.containers.vert = {
            image = "ghcr.io/vert-sh/vert:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:8082:80"
            ];
        };

        services.caddy.virtualHosts = {

            "vert.azutech.cc".extraConfig = ''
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

                reverse_proxy http://127.0.0.1:8082                
            '';

        };

    };
}
