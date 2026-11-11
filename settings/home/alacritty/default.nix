{ osConfig, ... }: {
    wayland.windowManager.sway.customConfig.openKeybinds.t = "alacritty";
    wayland.windowManager.sway.customConfig.openKeybinds.r = "alacritty --command nu";
    programs.alacritty = {
        settings = {
            terminal.shell = "zellij";
            window.opacity = 0.5;
            font = { normal = { family = osConfig.theme.font.name; }; };
            colors = {
                primary = {
                    foreground = osConfig.theme.colors.secondary.strong;
                    dim_foreground = osConfig.theme.colors.secondary.medium;
                    background = osConfig.theme.colors.primary.weak;
                };
            };
        };
    };
}
