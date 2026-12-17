# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.environment.noctalia = {
        enable = lib.mkEnableOption "environment.noctalia";

        greeter.enable = lib.mkEnableOption "environment.noctalia.greeter";

        include-recommended = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "environment.noctalia.include-recommended";
        };
    };

    config = lib.mkIf config.modules.environment.noctalia.enable (
        lib.mkMerge [
            {
                programs.noctalia.enable = true;
            }

            (lib.mkIf config.modules.environment.noctalia.greeter.enable {
                services.displayManager.noctalia-greeter = {
                    enable = true;
                    settings = {
                        cursor = {
                            theme = "phinger-cursors-dark";
                            size = 24;
                            path = pkgs.phinger-cursors;
                        };
                        keyboard.layout = "us";
                    };
                };

            })

            (lib.mkIf config.modules.environment.noctalia.include-recommended {
                programs.noctalia.recommendedServices.enable = true;
            })
        ]
    );
}
