{ inputs, config, lib, pkgs, ... }: {

    options.modules.environment.wayland.enable = lib.mkEnableOption "environment.wayland";

	config = lib.mkIf config.modules.environment.wayland.enable {

        home.sessionVariables = {
            QT_QPA_PLATFORM = "wayland;xcb";
        };
		
	};
}
