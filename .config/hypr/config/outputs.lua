local home = os.getenv("HOME")

hl.monitor({
    output = "DP-1",
    mode = "1920x1080@74.97",
    position = "0x0",
    scale = 1,
    icc = home .. "/Documents/icc/FxxT45xF.icm",
    --scale = 1.25,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@74.97",
    position = "-1920x-180",
    scale = 1,
    icc = home .. "/Documents/icc/SxxC31x.icm"
--    disabled = true,
})

if Laptop then
    hl.monitor({
        output = "LVDS-1",
        mode = "1600x900@59.98",
        --mode = "1280x720" --gaming
        position = "0x0",
        scale = 1,
        icc = home .. "/Documents/icc/TPLCD60.ICM.icc",
    })
end
