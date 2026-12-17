# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.homepage = {
        enable = lib.mkEnableOption "services.homepage";
    };

    config = lib.mkIf config.modules.services.homepage.enable {

        services.homepage-dashboard = {
            enable = true;
            allowedHosts = "localhost:8082,127.0.0.1:8082,dashboard.azutech.cc";

            environmentFiles = [
                "/var/lib/homepage/secrets.env"
            ];

            settings = {
                title = "Atlas";

                theme = "dark";
                color = "neutral";
                headerStyle = "clean"; # Options: "underlined", "boxed", "clean", "boxedWidgets"
                cardBlur = "sm"; # Options: "sm", "md", "lg", "xl", or remove if using solid surfaces
                hideVersion = true;

                groups = [ # IN ORDER
                    "System Monitoring"
                    "Networking"
                    "Media"
                    "Games"
                    "Tools"
                ];

                layout = { # NOT IN ORDER
                    "System Monitoring" = {
                        style = "row";
                        columns = 5;
                    };
                    "Networking" = {
                        style = "row";
                        columns = 4;
                    };
                    "Media" = {
                        style = "row";
                        columns = 6;
                    };
                    "Games" = {
                        style = "row";
                        columns = 2;
                    };
                    "Tools" = {
                        style = "row";
                        columns = 2;
                    };
                };
            };

            widgets = [
                {
                    openmeteo = {
                        label = "San Diego";
                        latitude = 32.937012;
                        longitude = -117.098145;
                        timezone = "America/Los_Angeles";
                        units = "metric";
                        cache = 5;
                        format = {
                            maximumFractionDigits = 1;
                        };
                    };
                }
            ];

            services = [
                {
                    "System Monitoring" = [
                        {
                            "CPU" = {
                                widget = {
                                    type = "glances";
                                    url = "https://glances.azutech.cc";
                                    version = 4;
                                    metric = "cpu";
                                    refreshInterval = 2000;
                                };
                            };
                        }
                        {
                            "Memory" = {
                                widget = {
                                    type = "glances";
                                    url = "https://glances.azutech.cc";
                                    version = 4;
                                    metric = "memory";
                                    refreshInterval = 2000;
                                };
                            };
                        }
                        {
                            "Disk Usage" = {
                                widget = {
                                    type = "glances";
                                    url = "https://glances.azutech.cc";
                                    version = 4;
                                    metric = "fs:/";
                                    chart = false;
                                };
                            };
                        }
                        {
                            "Top Processes" = {
                                widget = {
                                        type = "glances";
                                        url = "https://glances.azutech.cc";
                                        version = 4;
                                        metric = "process";
                                        refreshInterval = 5000;
                                };
                            };
                        }
                        {
                            "Containers" = {
                                widget = {
                                    type = "glances";
                                    url = "https://glances.azutech.cc";
                                    version = 4;
                                    metric = "containers";
                                    refreshInterval = 5000;
                                };
                            };
                        }
                    ];
                }
                {
                    "Networking" = [
                        {
                            "AdGuard Home" = {
                                icon = "adguard-home.png";
                                href = "https://adguard.azutech.cc";
                                description = "DNS filtering & query stats";

                                type = "adguard";
                                url = "http://127.0.0.1:3000";
                                #username = "{{HOMEPAGE_VAR_ADGUARD_USER}}";
                                #password = "{{HOMEPAGE_VAR_ADGUARD_PASS}}";
                            };
                        }
                        {
                            "Unbound" = {
                                icon = "unbound.png";
                                description = "Local recursive DNS resolver";
                            };
                        }
                        {
                            "Tailscale" = {
                                icon = "tailscale.png";
                                description = "Private mesh network";
                            };
                        }
                        {
                            "Caddy" = {
                                icon = "caddy.png";
                                description = "Reverse proxy & TLS termination";
                            };
                        }
                    ];
                }
                {
                    "Media" = [
                        {
                            "AIOStreams" = {
                                icon = "aiostreams.png";
                                href = "https://aiostreams.azutech.cc";
                                description = "Stream aggregator";
                            };
                        }
                        {
                            "Jellyfin" = {
                                icon = "jellyfin.png";
                                href = "https://jellyfin.azutech.cc";
                                description = "Stream client";

                                widget = {
                                    type = "jellyfin";
                                    url = "http://127.0.0.1:3000/jellyfin";
                                    key = "{{HOMEPAGE_VAR_JELLYFIN_KEY}}";

                                    enableBlocks = true;
                                    enableNowPlaying = true;
                                };
                            };
                        }
                        {
                            "Lidarr" = {
                                icon = "lidarr.png";
                                href = "https://lidarr.azutech.cc";
                                description = "Music library & release automation";

                                widget = {
                                    type = "lidarr";
                                    url = "http://127.0.0.1:8686";
                                    key = "{{HOMEPAGE_VAR_LIDARR_KEY}}";
                                };
                            };
                        }
                        {
                            "Navidrome" = {
                                icon = "navidrome.png";
                                href = "https://navidrome.azutech.cc";
                                description = "Subsonic music server";

                                widget = {
                                    type = "navidrome";
                                    url = "http://127.0.0.1:4533";
                                    user = "{{HOMEPAGE_VAR_NAVIDROME_USER}}";
                                    token = "{{HOMEPAGE_VAR_NAVIDROME_TOKEN}}";
                                    salt = "{{HOMEPAGE_VAR_NAVIDROME_SALT}}";
                                };
                            };
                        }
                        {
                            "Feishin" = {
                                icon = "feishin.png";
                                href = "https://feishin.azutech.cc";
                                description = "Modern music web client";
                            };
                        }
                        {
                            "slskd" = {
                                icon = "slskd.png";
                                href = "https://slskd.azutech.cc";
                                description = "Soulseek client & transfers";

                                widget = {
                                    type = "slskd";
                                    url = "http://127.0.0.1:5030";
                                    key = "{{HOMEPAGE_VAR_SLSKD_KEY}}";
                                };
                            };
                        }
                    ];
                }
                {
                    "Games" = [
                        {
                            "Minecraft Server" = {
                                icon = "minecraft.png";
                                href = "https://mcrcon.azutech.cc";
                                description = "Game server (:25565)";
                            };
                        }
                    ];
                }
                {
                    "Tools" = [
                        {
                            "PDF Tools (BentoPDF)" = {
                                icon = "bentopdf.png";
                                href = "https://pdftools.azutech.cc";
                                description = "Local browser PDF utilities";
                            };
                        }
                        {
                            "Remove BG (bg0)" = {
                                icon = "removedotbg.png";
                                href = "https://removebg.azutech.cc";
                                description = "Local background removal";
                            };
                        }
                    ];
                }
            ];
        };

        systemd.services.homepage-dashboard.environment = {
            HOMEPAGE_AUTH_ENABLED = "true";
            HOMEPAGE_EXTERNAL_URL = "https://dashboard.azutech.cc";
        };

        services.caddy.virtualHosts = {

            "dashboard.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:8082
            '';

        };

    };
}


