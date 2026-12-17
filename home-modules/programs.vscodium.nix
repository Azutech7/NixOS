# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }:

let
  open-vsx-pkgs = inputs.nix-vscode-extensions.extensions.${pkgs.system}.open-vsx;
in
{
    options.modules.programs.vscodium = {
        enable = lib.mkEnableOption "programs.vscodium";
    };

    config = lib.mkIf config.modules.programs.vscodium.enable {

        programs.vscodium = {
            enable = true;

            profiles.default.extensions = (with pkgs.vscode-extensions; [
                jnoortheen.nix-ide
                zhuangtongfa.material-theme
                redhat.java
                redhat.vscode-yaml
                pkief.material-icon-theme
                esbenp.prettier-vscode
                ms-vscode.cmake-tools
                shd101wyy.markdown-preview-enhanced
            ]) ++ (with open-vsx-pkgs; [
                jeanp413.open-remote-ssh
            ]);
        };

    };
}
