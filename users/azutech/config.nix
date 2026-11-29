{ inputs, pkgs, lib, config, ... }: {

    imports = [
        ./theme-profile.selenized.nix
    ];

    modules = {
        # Core
        bash.enable = true;
        btop.enable = true;
        cava.enable = true;
        firefox.enable = true;
        fastfetch.enable = true;
        kitty.enable = true;
        micro.enable = true;
        theme.enable = true;
        wayland-clipboard.enable = true;

        # Extra
        #environment.cosmic.enable = true; <- broken basically
        vscodium.enable = true;

        environment.umbriel.enable = true;
        environment.noctalia.enable = true;

        programs.nvf.enable = true;
        programs.libreoffice.enable = true;

        programs.flatpak.enable = true;
        programs.flatpak.sober.enable = true;
    };

    home.packages = with pkgs; [
        discord
        zoom-us
        environment.systemPackages = with pkgs; [
        (prismlauncher.override {
            jdks = [
            jdk25
            jdk21
            jdk17
            jdk8
            ];
        })
        ];
        feishin
        heroic
        grim
        slurp
    ];

    programs.git.enable = true;
	programs.git.settings = {
		user.name = "Mason Heuberger (Azutech, Azutech7)";
		user.email = "masonheuberger@gmail.com";
	};

}
