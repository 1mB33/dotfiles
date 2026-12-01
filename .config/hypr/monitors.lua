hl.monitor({ 
    output = "DP-2",
    mode = "2560x1440@144",
    position = "0x0",
    scale = 1
})
hl.monitor({ 
    output = "DP-1",
    mode = "2560x1440@240",
    position = "2560x0",
    scale = 1,
    bitdepth = 10,
    -- cm = "hdr",
    cm = "auto",
    sdrbrightness = 1.,
    vrr = 2
})
hl.monitor({ 
    output = "HDMI-A-1",
    mode = "3840x2160@60",
    position = "5120x0",
    scale = 2,
    bitdepth = 10,
    -- cm = "hdr",
    cm = "auto",
    sdrbrightness = 1.,
    vrr = 2
})
