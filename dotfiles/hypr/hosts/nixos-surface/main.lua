local monitor = "eDP-1"

local programs = {
  terminal = "kitty",
  file_manager = "thunar",
  menu = "fuzzel --show drun",
}

hl.monitor({
  output = monitor,
  mode = "2736x1824@59.96",
  position = "0x0",
  scale = 1.5,
})

hl.on("hyprland.start", function()
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("hyprsunset")
  hl.exec_cmd("wvkbd-mobintl -L 300 --hidden")
  hl.exec_cmd("/home/sand/nixos-config/dotfiles/eww/scripts/launch_eww.sh")
  hl.exec_cmd("dropbox")
end)

hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("XCURSOR_SIZE", "48")
hl.env("HYPRCURSOR_SIZE", "48")

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 8,
    border_size = 3,
    col = {
      active_border = {
        colors = {
          "rgba(8ec07cff)",
          "rgba(035410ff)",
        },
        angle = 45,
      },
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    -- layout = "dwindle",
  },
  decoration = {
    active_opacity = 0.95,
    inactive_opacity = 0.8,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = "rgba(1a1a1aee)",
    },
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },
  animations = {
    enabled = true,
  },
  dwindle = {
    -- pseudotile = true,
    preserve_split = true,
  },
  master = {
    new_status = "master",
  },
  misc = {
    font_family = "Departure Mono",
    force_default_wallpaper = -1,
    disable_hyprland_logo = false,
    disable_splash_rendering = true,
  },
  input = {
    kb_layout = "us",
    kb_variant = "dvorak",
    kb_model = "",
    kb_options = "ctrl:swapcaps",
    kb_rules = "",
    follow_mouse = 2,
    accel_profile = "flat",
    sensitivity = 0.75,
    touchpad = {
      natural_scroll = false,
    },
  },
  gestures = {
    workspace_swipe_touch = true,
    workspace_swipe_cancel_ratio = 0.15,
  },
  plugins = {
       hyprgrass = {

           -- sensitivity = 4.0,

  --           -- must be >= 3
  --           workspace_swipe_fingers = 3,

  --           -- switching workspaces by swiping from an edge, this is separate from workspace_swipe_fingers
  --           -- and can be used at the same time
  --           -- possible values: l, r, u, or d
  --           -- to disable it set it to anything else
  --           workspace_swipe_edge = d,

  --           -- in milliseconds
  --           long_press_delay = 400,

  --           -- resize windows by long-pressing on window borders and gaps.
  --           -- If general:resize_on_border is enabled, general:extend_border_grab_area is
  --           -- used for floating windows
  --           resize_on_border_long_press = true,

  --           -- in pixels, the distance from the edge that is considered an edge
  --           edge_margin = 10,

  --           -- emulates touchpad swipes when swiping in a direction that does not trigger
  --           -- workspace swipe. ONLY triggers when finger count is equal to
  --           -- workspace_swipe_fingers.

  --           -- might be removed in the future in favor of event hooks
  --           emulate_touchpad_swipe = false,

  --           hyprgrass-bind = , edge:d:u, exec firefox,
  --           hyprgrass-bindm = , longpress:2, movewindow,
  --           hyprgrass-bind = , pinch:2:o, sendshortcut, CONTROL_L, PLUS, class:^(Aseprite)$,
  --     },
   },
   },
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

local main_mod = "SUPER"

hl.bind(main_mod .. " + code:36", hl.dsp.exec_cmd(programs.terminal), { release = true })
hl.bind(main_mod .. " + Q", hl.dsp.window.kill())
hl.bind(main_mod .. " + B", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + E", hl.dsp.exec_cmd(programs.menu))
hl.bind(main_mod .. " + P", hl.dsp.layout("pseudo"))
hl.bind(main_mod .. " + A", hl.dsp.exec_cmd("hyprpicker -a -r"))
hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(main_mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(main_mod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(main_mod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(main_mod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(main_mod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(main_mod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(main_mod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(main_mod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(main_mod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(main_mod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(main_mod .. " + 0", hl.dsp.focus({ workspace = 10 }))

hl.bind(main_mod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(main_mod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(main_mod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(main_mod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(main_mod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(main_mod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(main_mod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(main_mod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(main_mod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(main_mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

hl.bind(main_mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("PRINT",
  hl.dsp.exec_cmd(
  "mkdir -p ~/sd256/Dropbox/Screenshots/Screenshots/$(date +%Y-%m)/ && grimblast --freeze save area ~/sd256/Dropbox/Screenshots/Screenshots/$(date +%Y-%m)/$(date +%d_%H-%M-%S).png"))
hl.bind(main_mod .. " + mouse_down", hl.dsp.exec_cmd("hyprctl dispatch workspace e+1"), { mouse = true })
hl.bind(main_mod .. " + mouse_up", hl.dsp.exec_cmd("hyprctl dispatch workspace e-1"), { mouse = true })

hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume",
  hl.dsp.exec_cmd(
  "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && echo \"$(wpctl get-volume @DEFAULT_SINK@ > $HOME/.config/eww/data/current_volume.txt)\""),
  { repeating = true })
hl.bind("XF86AudioLowerVolume",
  hl.dsp.exec_cmd(
  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && echo \"$(wpctl get-volume @DEFAULT_SINK@ > $HOME/.config/eww/data/current_volume.txt)\""),
  { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})

hl.window_rule({
  name = "move-hyprland-run",
  match = { class = "hyprland-run" },
  move = "20 monitor_h-120",
  float = true,
})

hl.window_rule({
  name = "aseprite",
  match = { class = "Aseprite" },
  workspace = "5",
  tile = true,
})
hl.window_rule({ match = { class = "Aseprite" }, opacity = "1.0 override 1.0 override 1.0 override" })
hl.window_rule({ match = { title = ".*png.*" }, no_dim = true })
hl.window_rule({ match = { title = ".*png.*" }, opacity = "1.0 override 1.0 override 1.0 override" })
hl.window_rule({ match = { title = ".*jpg.*" }, no_dim = true })
hl.window_rule({ match = { title = ".*jpg.*" }, opacity = "1.0 override 1.0 override 1.0 override" })

hl.workspace_rule({ workspace = "special:spotify", on_created_empty = "spotify", monitor = monitor })
hl.window_rule({ match = { initial_class = "[sS]potify" }, float = true })
hl.window_rule({ match = { initial_class = "[sS]potify" }, size = "0.8*monitor_w 0.8*monitor_h" })
hl.window_rule({ match = { initial_class = "[sS]potify" }, center = true })
hl.window_rule({ match = { initial_class = "[sS]potify" }, workspace = "special:spotify silent" })
