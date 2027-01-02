# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.vlc = {
        enable = lib.mkEnableOption "programs.vlc";
    };
    
    # -- BROKEN --
    # config = lib.mkIf config.modules.programs.vlc.enable (
    #     let
    #         vlc-wayland = pkgs.symlinkJoin {
    #             name = "vlc-wayland";
    #             paths = [ pkgs.vlc ];
    #             nativeBuildInputs = [ pkgs.makeWrapper ];
    #             postBuild = ''
    #                 wrapProgram $out/bin/vlc \
    #                     --unset DISPLAY
    #
    #                 rm -f $out/share/applications/vlc.desktop
    #                 substitute ${pkgs.vlc}/share/applications/vlc.desktop $out/share/applications/vlc.desktop \
    #                     --replace-fail "${pkgs.vlc}/bin/vlc" "$out/bin/vlc"
    #             '';
    #         };
    #     in
    #     {
    #         home.packages = [
    #             vlc
    #             vlc-wayland
    #         ];
    #     }
    # );

    config = lib.mkIf config.modules.programs.vlc.enable {

        home.packages = with pkgs; [
            vlc
        ];

    };
}
