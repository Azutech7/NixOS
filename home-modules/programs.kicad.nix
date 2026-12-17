# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.kicad = {
        enable = lib.mkEnableOption "programs.kicad";
    };
    
    # -- BROKEN --
    # config = lib.mkIf config.modules.programs.kicad.enable (
    #     let
    #         kicad-xwayland = pkgs.symlinkJoin {
    #             name = "kicad-xwayland";
    #             paths = [ pkgs.kicad ];
    #             nativeBuildInputs = [ pkgs.makeWrapper ];
    #             postBuild = ''
    #                 for bin in $out/bin/*; do
    #                 wrapProgram "$bin" \
    #                 --set GDK_BACKEND x11
    #                 done
    #             '';
    #         };
    #     in
    #     {
    #         home.packages = [
    #             kicad-xwayland
    #         ];
    #     }
    # );
    
    config = lib.mkIf config.modules.programs.kicad.enable {

        home.packages = with pkgs; [
            kicad
        ];

    };
}
