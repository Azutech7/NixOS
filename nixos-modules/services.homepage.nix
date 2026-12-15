{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.homepage = {
        enable = lib.mkEnableOption "services.homepage";
    };

    config = lib.mkIf config.modules.services.homepage.enable {

        services.homepage-dashboard = {
            enable = true;
            allowedHosts = "localhost:8082,127.0.0.1:8082,dashboard.azutech.cc";

            settings = {
                title = "Atlas";
                layout = {
                    "System Monitoring" = {
                        style = "row";
                        columns = 3;
                    };
                    "Networking" = {
                        style = "row";
                        columns = 4;
                    };
                    "Media" = {
                        style = "row";
                        columns = 5;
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
                    glances = {
                        url = "https://glances.azutech.cc";
                        version = 5;
                        cpu = true;
                        mem = true;
                        uptime = true;
                        cputemp = true;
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
                                version = 5;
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
                                version = 5;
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
                                version = 5;
                                metric = "fs:/";
                                chart = false;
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
                                icon = "jellyfin.png";
                                href = "https://aiostreams.azutech.cc";
                                description = "Stream aggregator & client";
                            };
                        }
                        {
                            "Lidarr" = {
                                icon = "lidarr.png";
                                href = "https://lidarr.azutech.cc";
                                description = "Music library & release automation";
                            };
                        }
                        {
                            "Navidrome" = {
                                icon = "navidrome.png";
                                href = "https://navidrome.azutech.cc";
                                description = "Subsonic music server";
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
                                icon = "pdf.png";
                                href = "https://pdftools.azutech.cc";
                                description = "Local browser PDF utilities";
                            };
                        }
                        {
                            "Remove BG (bg0)" = {
                                icon = "image.png";
                                href = "https://removebg.azutech.cc";
                                description = "Local background removal";
                            };
                        }
                    ];
                }
            ];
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


