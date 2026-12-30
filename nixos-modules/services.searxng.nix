# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.searxng = {
        enable = lib.mkEnableOption "services.searxng";
    };

    config = lib.mkIf config.modules.services.searxng.enable {

        services.searx = {
            enable = true;
            package = pkgs.searxng;

            redisCreateLocally = true;
            environmentFile = config.sops.templates."services/searxng/secrets.env".path;

            settings = {
                server = {
                    bind_address = "172.17.0.1";
                    port = 8888;
                    base_url = "https://search.azutech.cc/";
                    limiter = false; # Because private only
                };

                outgoing = {
                    request_timeout = 6.0;
                    pool_connections = 100;
                    pool_maxsize = 20;
                };

                ui = {
                    default_theme = "simple";
                    theme_args.simple_style = "dark"; # Options: "auto", "light", "dark", "black"
                    center_alignment = true;
                    infinite_scroll = true;
                    query_in_title = true;
                    static_use_hash = true;
                };

                search = {
                    formats = [ "html" "json" "rss" ];
                };

                engines = [
                    {
                        name = "wolframalpha";
                        disabled = false;
                    }
                ];
            };
        };

        services.caddy.virtualHosts = {

            "search.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://172.17.0.1:8888
            '';

        };

        sops = {
            secrets = {
                "services/searxng/SEARXNG_SECRET" = {};
            };

            templates."services/searxng/secrets.env" = {
                content = ''
                    SEARXNG_SECRET=${config.sops.placeholder."services/searxng/SEARXNG_SECRET"}
                '';

                restartUnits = [ "searxng.service" ];
            };
        };

    };
}
