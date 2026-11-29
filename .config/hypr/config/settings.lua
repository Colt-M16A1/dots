hl.config({
    general = {
        allow_tearing = true,
        gaps_in = 4,
        gaps_out = 10,
        border_size = 2,
    },
    group = {
        groupbar = {
            font_size = 15,
            height = 25,
            indicator_height = 3,
            gaps_in = 3,
            gaps_out = 3,
            gradients = true,
            gradient_round_only_edges = false,
            gradient_rounding = 5,
        },
    },
    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            popups = true,
            input_methods = true,
        },
        shadow = {
            enabled = true,
        },
    },
    cursor = {
        inactive_timeout = 5,
        zoom_disable_aa = true,
    },
    misc = {
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        disable_autoreload = true,
        middle_click_paste = false,
        enable_swallow = false,
        swallow_regex = Term,
        swallow_exception_regex = "^(.*)(Blender)(.*)",
        enable_anr_dialog = false,
        font_family = "BlexMono Nerd Font Mono",
    },
    render = {
        icc_vcgt_enabled = true,
    },
    debug = {
        --disable_logs = false,
        --overlay = true,
    },
})

local function isIntelGPU()
    local handle = io.popen("lspci | grep -i vga")
    if handle == nil then
        return nil
    end
    local result = handle:read("*a"):lower()
    handle:close()

    return result:find("intel") ~= nil
end

Laptop = isIntelGPU()

package.path = package.path .. ";./?.lua;./?/init.lua"
local smw = require("plugins.split-monitor-workspaces")
smw.setup({
    workspace_count = 9,
    keep_focused = true,
    enable_notifications = false,
    enable_persistent_workspaces = false,
    enable_wrapping = false,
    link_monitors = false,
    monitor_priority = { "DP-1", "HDMI-A-1" },
})

if Laptop then
    hl.config({
        render = {
            direct_scanout = 2,
            new_render_scheduling = true,
        },
    })
    smw.setup({ monitor_priority = { "LVDS-1" } })

    local f = io.open("/sys/class/power_supply/BAT0/status", "r")
    if not f then
        return nil
    end
    local status = f:read("*l"):lower()
    f:close()
    local battery = status:find("discharging") ~= nil

    if battery then
        hl.config({
            decoration = {
                blur = { enabled = false },
                shadow = { enabled = false },
            },
        })
    end
else
    hl.config({
        render = {
            direct_scanout = 0, -- TF2 black screen??
        },
        misc = {
            vrr = 2,
        },
        cursor = {
            default_monitor = "DP-1",
        },
        decoration = {
            wobble = {
                enabled = true,
                intensity = 0.3,
            },
        },
    })
    smw.setup({ monitor_priority = { "DP-1", "HDMI-A-1" } })
end

hl.curve("specialWorkSwitch", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("emphasizedAccel", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("standard", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })

hl.animation({ leaf = "layersIn", enabled = true, speed = 5, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "emphasizedAccel", style = "slide" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 5, bezier = "standard" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "emphasizedDecel" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "emphasizedAccel" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, bezier = "standard" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "standard" })
hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 4,
    bezier = "specialWorkSwitch",
    style = "slidefadevert 15%",
})

hl.animation({ leaf = "fade", enabled = true, speed = 6, bezier = "standard" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "standard" })

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 22")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme Bibata-Modern-Classic")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 22")
end)
