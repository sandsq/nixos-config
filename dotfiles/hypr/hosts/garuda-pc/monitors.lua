return function(monitors)
  hl.monitor({
    output = monitors.main,
    mode = "2560x1440@144",
    -- mode = "-1920x320@144",
    position = "0x0",
    scale = 1,
    vrr = true,
  })
  hl.monitor({
    output = monitors.top,
    mode = "2560x1440@144",
    position = "0x-1440",
    scale = 1,
  })
end
