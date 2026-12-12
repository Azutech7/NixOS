{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.pdftools = {
        enable = lib.mkEnableOption "services.pdftools";
    };

    config = lib.mkIf config.modules.services.pdftools.enable {

        services.bentopdf = {
            enable = true;
            domain = "pdftools.azutech.cc";
            package = pkgs.bentopdf;

            caddy = {
                enable = true;

                virtualHost = {
                    hostName = "pdftools.azutech.cc"; # No backend port

                    extraConfig = ''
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
                    '';
                };
            };
        };

    };
}