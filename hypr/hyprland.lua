--- REQUIRE ---
require("config.style")
require("config.input")
require("config.layout")
require("config.rules")
require("config.binds")


--- AUTOSTART ---
hl.on("hyprland.start", function () 
    hl.exec_cmd("swayidle -w lock 'pidof swaylock || swaylock' before-sleep 'loginctl lock-session' after-resume 'hyprctl dispatch dpms on' timeout 900 'swaylock'")
    hl.exec_cmd("swaybg -i ~/dotfiles/wpp.jpg")
    hl.exec_cmd("wlsunset -t 3000 -T 3001")
    hl.exec_cmd("waybar")
    hl.exec_cmd("dunst")

    hl.exec_cmd("syncthing --no-browser")
end)


--- ENVIRONMENT ---
hl.env("XCURSOR_THEME", "GoogleDot-Black")
hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")


---  MISC  ---
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})
