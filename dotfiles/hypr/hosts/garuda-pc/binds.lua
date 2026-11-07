local main_mod = "SUPER"



-- Scratch / special workspaces
hl.bind(main_mod .. " + semicolon",
  hl.dsp.exec_cmd(os.getenv("HOME") .. "/Dropbox/linux/hypr/doublekonsolescratchpad.sh &"))
hl.bind(main_mod .. " + J", hl.dsp.exec_cmd(os.getenv("HOME") .. "/Dropbox/linux/hypr/specialff.sh"))
hl.bind(main_mod .. " + CTRL + O", hl.dsp.workspace.toggle_special("spotify"))
hl.bind(main_mod .. " + K", hl.dsp.workspace.toggle_special("shortcuts"))
-- hl.bind(main_mod .. " + CTRL + D", hl.dsp.workspace.toggle_special("discord"))
hl.bind(main_mod .. " + CTRL + D", hl.dsp.exec_cmd("discord"))
-- hl.bind("F9", hl.dsp.pass({ window = "class:^(discord)$" }))
-- hl.bind("F8", hl.dsp.pass({ window = "class:^(discord)$" }))
hl.bind("CTRL + SHIFT + M", hl.dsp.pass({ window = "class:^(discord)$" }))
-- hl.bind("F9", hl.dsp.exec_cmd([[hyprctl dispatch 'hl.dsp.send_shortcut({ mods = "", key = "F9", window = "class:discord" })']]))
-- Send SUPER + F4 to OBS when SUPER + F10 is pressed.
hl.bind("F9", hl.dsp.send_shortcut({ mods = "CTRL + SHIFT", key = "M", window = "class:(discord)" }))

hl.bind(main_mod .. " + EQUAL", function()
                 hl.timer(function()
                   hl.dispatch(hl.dsp.dpms({ action = "toggle" }))
                 end, {timeout = 100, type = "oneshot"})
               end)
-- hl.bind(main_mod .. " + SHIFT + EQUAL", function()
--                  hl.timer(function()
--                    hl.dispatch(hl.dsp.dpms({ action = "enable" }))
--                  end, {timeout = 500, type = "oneshot"})
--                end)
hl.bind(main_mod .. " + code:36", hl.dsp.exec_cmd("konsole"), { release = true })
hl.bind(main_mod .. " + Q", hl.dsp.window.close())
hl.bind(main_mod .. " + CTRL + M",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(main_mod .. " + B", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + E", hl.dsp.exec_cmd("fuzzel --show drun"))
hl.bind(main_mod .. " + X", hl.dsp.layout("togglesplit"))
hl.bind(main_mod .. " + A", hl.dsp.exec_cmd("hyprpicker -a"))

-- Scrolling layout focus
hl.bind(main_mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + s", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + n", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + t", hl.dsp.focus({ direction = "down" }))

-- Scrolling layout resize
hl.bind(main_mod .. " + r", hl.dsp.layout("colresize -conf"))
hl.bind(main_mod .. " + l", hl.dsp.layout("colresize +conf"))

-- Scrolling layout swap
hl.bind(main_mod .. " + c", hl.dsp.layout("swapcol r"))
hl.bind(main_mod .. " + g", hl.dsp.layout("swapcol l"))

hl.bind(main_mod .. " + d", hl.dsp.layout("consume_or_expel prev"))
hl.bind(main_mod .. " + slash", hl.dsp.layout("consume_or_expel next"))

-- Move windows
hl.bind(main_mod .. " + m", hl.dsp.window.move({ direction = "left" }))
hl.bind(main_mod .. " + z", hl.dsp.window.move({ direction = "right" }))
hl.bind(main_mod .. " + v", hl.dsp.window.move({ direction = "up" }))
hl.bind(main_mod .. " + w", hl.dsp.window.move({ direction = "down" }))

hl.bind(main_mod .. " + SHIFT + v", hl.dsp.window.resize({ x = 0, y = 10, relative = true}), { repeating = true })
hl.bind(main_mod .. " + SHIFT + w", hl.dsp.window.resize({ x = 0, y = -10, relative = true}), { repeating = true })


-- Switch workspaces
hl.bind(main_mod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(main_mod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("CTRL + 2", hl.dsp.focus({ workspace = 2 }))

hl.bind(main_mod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(main_mod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(main_mod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(main_mod .. " + apostrophe", hl.dsp.focus({ workspace = 6 }))
hl.bind(main_mod .. " + comma", hl.dsp.focus({ workspace = 7 }))
hl.bind(main_mod .. " + period", hl.dsp.focus({ workspace = 8 }))
hl.bind(main_mod .. " + P", hl.dsp.focus({ workspace = 9 }))
hl.bind(main_mod .. " + Y", hl.dsp.focus({ workspace = 10 }))

-- Non-consuming move-window binds from bindn
hl.bind("ALT + SHIFT + right", hl.dsp.window.move({ direction = "right" }), { non_consuming = true })
hl.bind("ALT + SHIFT + left", hl.dsp.window.move({ direction = "left" }), { non_consuming = true })
hl.bind("ALT + SHIFT + up", hl.dsp.window.move({ direction = "up" }), { non_consuming = true })
hl.bind("ALT + SHIFT + down", hl.dsp.window.move({ direction = "down" }), { non_consuming = true })

-- Move active window to a workspace
hl.bind(main_mod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(main_mod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(main_mod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(main_mod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(main_mod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(main_mod .. " + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 6 }))
hl.bind(main_mod .. " + SHIFT + comma", hl.dsp.window.move({ workspace = 7 }))
hl.bind(main_mod .. " + SHIFT + period", hl.dsp.window.move({ workspace = 8 }))
hl.bind(main_mod .. " + SHIFT + P", hl.dsp.window.move({ workspace = 9 }))
hl.bind(main_mod .. " + SHIFT + Y", hl.dsp.window.move({ workspace = 10 }))

-- Move/resize windows with mouse dragging
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-- Screenshots / cursor
hl.bind("PRINT", hl.dsp.exec_cmd("~/Dropbox/linux/hypr/freezescreenshot.sh"))
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd("~/Dropbox/linux/hypr/recordregion.sh"))
hl.bind(main_mod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprctl setcursor qogir_hl 48"))

-- Media keys. binde -> repeating.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioPlay",
  hl.dsp.exec_cmd(
    "dbus-send --print-reply --dest=org.mpris.MediaPlayer2.spotify /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player.PlayPause"))
hl.bind("XF86AudioNext",
  hl.dsp.exec_cmd(
    "dbus-send --print-reply --dest=org.mpris.MediaPlayer2.spotify /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player.Next"))
hl.bind("XF86AudioPrev",
  hl.dsp.exec_cmd(
    "dbus-send --print-reply --dest=org.mpris.MediaPlayer2.spotify /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player.Previous"))

-- Pass keys through to OBS
hl.bind("CTRL + SHIFT + F9", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))
hl.bind("CTRL + SHIFT + F10", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))

-- experimental
hl.bind(main_mod .. " + CTRL + P", hl.dsp.window.pin({action = "toggle"}))