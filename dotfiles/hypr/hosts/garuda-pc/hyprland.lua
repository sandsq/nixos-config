-------------------
--- monitors
-------------------
local monitors = {
  main = "DP-3",
  top = "DP-2",
  tablet = "HDMI-A-2",
}

require("monitors")(monitors)


-------------------
--- programs and workspaces
-------------------
local programs = {
  terminal = "konsole",
  menu = "fuzzel --show drun",
}

local workspaces = {
  configs = "1",
  main = "2",
  steam = "3",
  code = "4",
  notes = "5",
  misc1 = "6",
  misc2 = "7",
  system_utils = "8",
  media = "9",
}

-------------------
--- autostart
-------------------
require("autostart")(workspaces)
-- hl.on("hyprland.start", function()
--   hl.exec_cmd("dbus-update-activation-environment --systemd HYPRLAND_INSTANCE_SIGNATURE")
--   -- hl.exec_cmd("hyprshade auto")
--   hl.exec_cmd("hyprsunset")

--   hl.exec_cmd("firefox --name=default -P default", { workspace = workspaces.main })

--   hl.exec_cmd("dropbox")
--   hl.exec_cmd("steam")
--   hl.exec_cmd("discover-overlay")
--   hl.exec_cmd("sleep 1 && subl") --, { workspace = workspaces.configs .. " silent" })
  
--   hl.timer(function()
--     hl.exec_cmd("pavucontrol", { workspace = workspaces.system_utils })--.. " silent" })
--   end, {timeout = 3000, type = "oneshot"})
--   hl.timer(function()
--     hl.exec_cmd("/usr/local/Astrill/astrill", { workspace = workspaces.system_utils }) -- .. " silent" })
--   end, {timeout = 3000, type = "oneshot"})
--   hl.exec_cmd("firefox --name=videos --no-remote -P videos", { workspace = workspaces.media .. " silent" })
--   hl.exec_cmd("awww-daemon")

--   hl.exec_cmd("/home/sand/Dropbox/linux/bars/waybar/launchwaybar.sh")
--   hl.exec_cmd("/home/sand/Dropbox/linux/bars/eww/desktopwidgets/launcheww.sh")

--   hl.exec_cmd("hyprctl setcursor qogir_hl 48")
--   hl.exec_cmd("systemctl --user start hyprpolkitagent")

--   hl.exec_cmd("dunst")
--   -- hl.exec_cmd("bluetoothctl connect 6C:56:97:58:A9:FF")
--   hl.exec_cmd("sleep 5 && spotify")

-- end)

-------------------
--- env variables
-------------------
hl.env("XCURSOR_SIZE", "48")
hl.env("HYPRCURSOR_THEME", "qogir_hl")
hl.env("HYPRCURSOR_SIZE", "48")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("NVD_BACKEND", "direct")


hl.config({
  debug = {
    disable_logs = true
  }
})

-------------------
--- appearance
-------------------
local active_opacity = 0.9
local inactive_opacity = 0.7

hl.config({
  general = {
    gaps_in = 5,
    -- gaps_out = { 5, 10, 5, 10, },
    gaps_out = { top = 5, right = 10, bottom = 5, left = 10 },
    border_size = 3,
    -- col.active_border = rgba(33ccffee) rgba(00ff99ee) 45deg
    -- col.active_border = rgba(f17829ee) rgba(fbbf77ee) 45deg # orangy
    -- col.active_border = rgba(ffacdeee) rgba(d35aa3ee) 45deg # pinkish
    col = {
      active_border = {
        colors = {
          "rgba(3CBFC6ee)",
          "rgba(5074D1ee)",
        },
        angle = 45,
      },
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = true,
    layout = "scrolling",
  },

  decoration = {
    rounding = 10,
    active_opacity = active_opacity,
    inactive_opacity = inactive_opacity,

    shadow = {
      enabled = true,
      range = 4,
      render_power = 2,
      color = "rgba(1a1a1aee)",
    },

    blur = {
      enabled = true,
      size = 5,
      passes = 2,
      new_optimizations = true,
      noise = 0.05,
      ignore_opacity = true,
      xray = true,
      brightness = 0.6,
    },
  },
  animations = {
    enabled = true,
  },
})

hl.curve("fast", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "fast" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 8, bezier = "fast", style = "slidefade 75%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 8, bezier = "default", style = "slidefadevert -25%" })

-- hl.animation({ leaf = "fadeLayers", enabled = true, speed = 100, bezier = "default" })
-- hl.layer_rule({
--     name  = "wallpaper-crossfade",
--     match = { namespace = "^hyprpaper$" },

--     animation = "fade",
-- })
hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        background_color        = 0x1a1a1a,
    },
})


-------------------
--- workspace and window appearance
-------------------

-------------------
--- layouts
-------------------
hl.config({
  dwindle = {
    preserve_split = true,
  }
})

hl.config({
  scrolling = {
    fullscreen_on_one_column = true,
    focus_fit_method = 1,
    -- follow_focus = false,
    direction = "right",
    explicit_column_widths = "0.333, 0.5, 0.667, 0.75, 1.0",
  }
})


-------------------
--- misc
-------------------

-------------------
--- input
-------------------
hl.config({
  input = {
    kb_layout = "us",
    -- dvorak is in keyboard hardware so don't need here
    kb_variant = "altgr-intl",
    kb_model = "",
    kb_options = "lv3:ralt_switch",
    kb_rules = "",

    follow_mouse = 2,
    float_switch_override_focus = 0,

    touchpad = {
      natural_scroll = false,
    },

    accel_profile = "flat",
    sensitivity = -0.1, -- -1.0 - 1.0, 0 means no modification.

    numlock_by_default = true,
  },
  cursor = {
    no_hardware_cursors = 1,
  },
})
-------------------
--- binds
-------------------
require("binds")

-------------------
--- workspace and window rules
-------------------

--- Layouts
hl.workspace_rule({ workspace = workspaces.main, layout = "scrolling", layout_opts = { direction = "right" } })
hl.workspace_rule({ workspace = workspaces.code, layout = "scrolling", layout_opts = { direction = "right" } })
hl.workspace_rule({ workspace = workspaces.notes, layout = "scrolling", layout_opts = { direction = "right" } })
hl.workspace_rule({ workspace = 7, layout = "scrolling", layout_opts = { direction = "right" } })
hl.workspace_rule({ workspace = 9, layout = "scrolling", layout_opts = { direction = "right" } })

--- Monitor assignments
hl.workspace_rule({ workspace = workspaces.configs, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.main, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.steam, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.code, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.notes, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.misc1, monitor = monitors.main })
hl.workspace_rule({ workspace = workspaces.misc2, monitor = monitors.top })
hl.workspace_rule({ workspace = workspaces.system_utils, monitor = monitors.top })
hl.workspace_rule({ workspace = workspaces.media, monitor = monitors.top })

--- Special workspaces with on-created-empty
-- hl.workspace_rule({ workspace = "special:spotify", on_created_empty = "spotify", monitor = monitors.main })
hl.on("workspace.created", function(ws)
    if ws.name ~= "special:spotify" then return end
    if not ws.is_empty then return end

    hl.exec_cmd("spotify", { workspace = ws.name })
end)
hl.on("workspace.created", function(ws)
    if ws.name ~= "special:shortcuts" then return end
    if not ws.is_empty then return end

    hl.exec_cmd("kate", { workspace = ws.name })
end)
-- hl.workspace_rule({ workspace = "special:shortcuts", on_created_empty = "kate", monitor = monitors.main })
-- hl.workspace_rule({ workspace = "special:discord", on_created_empty = "discord", monitor = monitors.main })

hl.window_rule({ name = "fullscreen", match = { fullscreen = true }, no_dim = true })

hl.window_rule({ match = { class = "firefox" }, opacity = active_opacity .. " override " .. active_opacity .. " override" })

hl.window_rule({ match = { class = "^(pavucontrol)$" }, workspace = workspaces.system_utils })
hl.window_rule({ match = { class = "^(Astrill)$" }, workspace = workspaces.system_utils })



hl.window_rule({
  name = "ffxiv launcher",
  match = { class = "^(steam_app_3156654695)$", initial_class = "^(steam_app_3156654695)$" },
  workspace = workspaces.steam,
})

hl.window_rule({
  name = "steam_workspace_silent",
  match = { class = "^(steam)$", initial_class = "^(steam)$" },
  workspace = workspaces.steam .. " silent",
})

hl.window_rule({
  name = "ffxiv",
  match = { class = "^(steam_app_0)$" },
  fullscreen = true,
  no_dim = true,
  opacity = "1.0 override 1.0 override 1.0 override",
})

-- hl.window_rule({ match = { class = "steam_app_3156654695" }, fullscreen = true })
hl.window_rule({ match = { title = "FINAL FANTASY XIV" }, fullscreen = true})


hl.window_rule({
  name = "games",
  match = { class = "(steam_app_1390190|steam_app_2139460|steam_app_2246340|steam_app_899770|dota2|steam_app_558990)" },
  workspace = workspaces.steam,
  fullscreen = true,
  no_dim = true,
  opacity = "1.0 override 1.0 override 1.0 override",
})

hl.window_rule({ match = { class = "^(code)$" }, workspace = workspaces.code })
hl.window_rule({ match = { class = "^(dev.zed.Zed)$" }, workspace = workspaces.code })

hl.window_rule({ match = { class = "videos" }, opacity = "1.0 override 1.0 override" })


local godot_name = "Godot"
hl.window_rule({ match = { class = godot_name }, no_dim = true })
hl.window_rule({ match = { class = godot_name }, tile = true })
hl.window_rule({ match = { class = "^(" .. godot_name .. ")$" }, opacity = "0.9 override 0.9 override" })
hl.window_rule({ match = { title = "Please Confirm\\.\\.\\." }, move = "5% 60%" })
hl.window_rule({ match = { title = "Create New Node" }, move = "1% 9%" })
hl.window_rule({
  name = "godot game window",
  match = { class = "^(fff)$"},
  float = true,
})
hl.window_rule({ 
  match = { 
    class = "ryza-crafting-prototype"
  },
  float = true,
  move = "(monitor_w*0.3) (monitor_h*0.1)" 
})
hl.window_rule({ 
  match = { 
    class = "typing-rpg"
  },
  float = true,
  move = "(monitor_w*0.2) (monitor_h*0.1)" 
})
hl.window_rule({ 
  match = { 
    -- title = ".*DEBUG.*"
    class = "normal map color trainer"
  },
  float = true,
  move = "(monitor_w*0.2) (monitor_h*0.1)" 
})
hl.window_rule({ 
  match = { 
    -- title = ".*DEBUG.*"
    class = "triangle-game"
  },
  float = true,
  move = "(monitor_w*0.2) (monitor_h*0.1)" 
})
hl.window_rule({ 
  match = { 
    -- title = ".*DEBUG.*"
    class = "bow mv"
  },
  float = true,
  move = "(monitor_w*0.2) (monitor_h*0.1)" 
})
hl.window_rule({
  match = {
    class = "steam_app_3393110"
  },
  scrolling_width = 1.0,
  opacity = 1.0
})


hl.window_rule({ match = { title = ".*YouTube.*" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { title = ".*Hulu.*" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { title = ".*Netflix.*" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { title = ".*Prime Video.*" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { title = ".*jpg.*" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { title = ".*png.*" }, opacity = "1 override 1 override" })

hl.window_rule({ match = { class = "com\\.obsproject\\.Studio" }, opacity = "1 1 override" })
hl.window_rule({ match = { class = "^(xdg-desktop-portal-gtk)$" }, float = true, size = "40% 50%" })


hl.window_rule({ match = { class = "^(obsidian)" }, workspace = workspaces.notes })
hl.window_rule({ match = { class = "^(subl)$" }, workspace = workspaces.configs .. " silent" })
hl.window_rule({ match = { class = "^(sublime_text)$" }, workspace = workspaces.configs .. " silent" })

hl.window_rule({ match = { class = "^(vlc)$" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { class = "^(krita)$" }, opacity = "1 override 1 override" })


hl.window_rule({ match = { class = "Aseprite" }, opacity = "1 override 1 override" })
hl.window_rule({ match = { class = "^(Aseprite)$" }, workspace = workspaces.media })
hl.window_rule({ match = { class = "^(Aseprite)$" }, tile = true })

hl.window_rule({ match = { title = "Edit Color Scheme — Konsole" }, size = "40% 50%" })
hl.window_rule({ match = { title = "Edit Profile.*" }, float = true, size = "50% 50%" })

hl.window_rule({ match = { title = "Open File" }, float = true })
hl.window_rule({ match = { title = "Open File" }, size = "40% 40%" })
hl.window_rule({ match = { title = "Open File" }, move = "(monitor_w*0.3) (monitor_h*0.1)" })

hl.window_rule({ match = { title = "Save File" }, float = true })
hl.window_rule({ match = { title = "Save File" }, size = "40% 40%" })
hl.window_rule({ match = { title = "Save File" }, move = "(monitor_w*0.3) (monitor_h*0.1)" })

--- Special workspace: Spotify
hl.window_rule({ match = { initial_class = "[sS]potify" }, float = true })
hl.window_rule({ match = { initial_class = "[sS]potify" }, size = "0.7*monitor_w 0.8*monitor_h" })
hl.window_rule({ match = { initial_class = "[sS]potify" }, center = true })
hl.window_rule({ match = { initial_class = "[sS]potify" }, workspace = "special:spotify silent" })

--- Special workspace: Kate (shortcuts)
hl.window_rule({ match = { class = "org.kde.kate" }, float = true })
hl.window_rule({ match = { class = "org.kde.kate" }, size = "0.95*monitor_w 0.9*monitor_h" })
hl.window_rule({ match = { class = "org.kde.kate" }, workspace = "special:shortcuts silent" })

--- Special workspace: Discord
hl.window_rule({ match = { class = "discord" }, float = true })
hl.window_rule({ match = { class = "discord" }, size = "0.95*monitor_w 0.9*monitor_h" })
hl.window_rule({ match = { class = "discord" }, workspace = workspaces.misc2 })
-- hl.window_rule({ match = { class = "discord" }, workspace = "special:discord silent" })

--- Special workspace: Terminal (scratch)
hl.workspace_rule({ workspace = "special:term", gaps_out = 50, gaps_in = 25, border_size = 5, monitor = monitors.main })
hl.window_rule({ match = { title = "scratch — Konsole" }, workspace = "special:term" })
hl.window_rule({ match = { title = "fx — Konsole" }, workspace = "special:term" })

--- Special workspace: Firefox (ws2)
hl.workspace_rule({ workspace = "special:ff", monitor = monitors.main, gaps_out = 50, gaps_in = 10, border_size = 5 })
hl.window_rule({ match = { class = "ws2" }, workspace = "special:ff silent" })
hl.window_rule({ match = { class = "ws2" }, monitor = monitors.main })
