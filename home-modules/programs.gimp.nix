{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.gimp = {
        enable = lib.mkEnableOption "programs.gimp";
    };
    
    config = lib.mkIf config.modules.programs.gimp.enable {
        
        home.packages = with pkgs; [
            gimp
        ];

    };
}