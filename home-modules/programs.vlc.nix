{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.vlc = {
        enable = lib.mkEnableOption "programs.vlc";
    };
    
    config = lib.mkIf config.modules.programs.vlc.enable (
        let
            vlc-wayland = pkgs.symlinkJoin {
                name = "vlc";
                paths = [ pkgs.vlc ];
                nativeBuildInputs = [ pkgs.makeWrapper ];
                postBuild = ''
                    wrapProgram $out/bin/vlc \
                        --unset DISPLAY

                    rm -f $out/share/applications/vlc.desktop
                    substitute ${pkgs.vlc}/share/applications/vlc.desktop $out/share/applications/vlc.desktop \
                        --replace-fail "${pkgs.vlc}/bin/vlc" "$out/bin/vlc"
                '';
            };
        in
        {
            home.packages = [
                vlc-wayland
            ];
        }
    );
}
