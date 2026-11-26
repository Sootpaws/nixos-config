{ pkgs, ... }: {
    home.packages = [ pkgs.chipass ];

    # This needs to get run through a shell to get the right env vars
    wayland.windowManager.sway.customConfig.openKeybinds.k =
        "nu --login --commands ChiPass";
}
