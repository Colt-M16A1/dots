hl.on("hyprland.start", function()
    hl.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0")
    hl.exec_cmd("kdeconnectd")

    hl.exec_cmd("~/.local/bin/mpdris2-rs --host 127.0.0.1:6600 --no-notification")
    hl.exec_cmd("listenbrainz-mpd")

    hl.exec_cmd("syncthing --no-browser")
    hl.exec_cmd("wireproxy -c ./wgpc.conf")

    hl.exec_cmd("foot -s")

    hl.exec_cmd("hypridle")

    hl.exec_cmd("noctalia")

    if Laptop then
        --hl.exec_cmd("jellyfin -w /usr/share/jellyfin/web --ffmpeg /usr/lib/jellyfin-ffmpeg/ffmpeg")
        hl.on("hyprland.start", function()
            hl.exec_cmd("brightnessctl --restore")
        end)
        hl.on("hyprland.shutdown", function()
            hl.exec_cmd("brightnessctl --save")
        end)
    end
end)
