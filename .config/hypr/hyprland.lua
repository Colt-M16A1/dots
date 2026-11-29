Terminal = "footclient"
Terminal2 = "alacritty"
Term = "foot"
Browser = "helium-browser"
Browser2 = "chromium"
Filemgr = "dolphin"
Filemgr2 = "thunar"
Music = Terminal .. " -e rmpc"

require("config.outputs")
require("config.input")
require("config.keys")
require("config.startup")
require("config.settings")
require("config.rules")
require("config.env")

local col = require("noctalia").colors

hl.window_rule({
    match = { xwayland = true },
    border_color = col.error,
})

-- For Noctalia Color templates
require("noctalia").apply_theme()

