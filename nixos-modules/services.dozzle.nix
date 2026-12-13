{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.dozzle = {
        enable = lib.mkEnableOption "services.dozzle";
    };

    config = lib.mkIf config.modules.services.dozzle.enable {

        

    };
}


