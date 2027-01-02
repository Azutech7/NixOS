# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.security.network.adguard-home = {
        enable = lib.mkEnableOption "common.security.network.adguard-home";
    };

    config = lib.mkIf config.modules.common.security.network.adguard-home.enable {

        services.adguardhome = {
            enable = true;
            openFirewall = true;

            mutableSettings = false;

            settings = {

                http = {
      				address = "0.0.0.0:8080";
    			};

                dns = {
                    bind_hosts = [  # Bind to IN-NET Tailscale IP & localhost
                        "100.118.213.98"
                        "127.0.0.1"
                    ];
                    port = 53;

                    # Forward allowed queries down to your local Unbound instance
                    upstream_dns = [
                        "127.0.0.1:5335" # Assuming Unbound is listening here
                    ];

                    bootstrap_dns = [
                        "127.0.0.1:5335"
                    ];
                };

                # Fully declarative list management
                filtering = {
                    protection_enabled = true;
                    filtering_enabled = true;

                    rewrites_enabled = true;
                    rewrites = [
                        {
                            domain = "*.azutech.cc";
                            answer = "100.118.213.98";
                            enabled = true;
                        }
                    ];
                };

                # Declarative blocklists fetched and auto-updated automatically
                filters = [
                    {
                        enabled = true;
                        name = "Hagezi Multi PRO (Ad & Tracker Blocking)";
                        url = "https://raw.githubusercontent.com/hagezi/dns-blocklists/main/adblock/pro.txt";
                    }
                ];
            };
        };

        services.caddy.virtualHosts = {

            "adguard.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://localhost:8080
            '';

        };

    };
}