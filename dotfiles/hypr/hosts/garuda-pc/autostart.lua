return function(workspaces)
  hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd HYPRLAND_INSTANCE_SIGNATURE")
    -- hl.exec_cmd("hyprshade auto")
    hl.exec_cmd("hyprsunset")

    hl.exec_cmd("firefox --name=default -P default", { workspace = workspaces.main })
    hl.exec_cmd("ladybird", { workspace = workspaces.main })

   hl.exec_cmd("/home/sand/Dropbox/linux/bars/waybar/launchwaybar.sh")
    hl.exec_cmd("/home/sand/Dropbox/linux/bars/eww/desktopwidgets/launcheww.sh")

    hl.exec_cmd("dropbox")
    hl.exec_cmd("sleep 3 && steam")
    hl.exec_cmd("discover-overlay")
    hl.exec_cmd("/home/sand/Downloads/Steam-Controller-Battery-Monitor-Linux-x86_64-1.0.1/Steam-Controller-Battery-Monitor")
    hl.exec_cmd("sleep 1 && subl") --, { workspace = workspaces.configs .. " silent" })
    

    hl.timer(function()
      hl.exec_cmd("/usr/local/Astrill/astrill", { workspace = workspaces.system_utils }) -- .. " silent" })
    end, {timeout = 5000, type = "oneshot"})
    hl.timer(function()
      hl.exec_cmd("pavucontrol", { workspace = workspaces.system_utils })--.. " silent" })
    end, {timeout = 5000, type = "oneshot"})

    hl.exec_cmd("firefox --name=videos --no-remote -P videos", { workspace = workspaces.media .. " silent" })
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("bash /home/sand/coding/nixos-config/dotfiles/hypr/hosts/garuda-pc/awww-wallpapers.sh")
    -- hl.exec_cmd("hyprpaper")

 

    hl.exec_cmd("hyprctl setcursor qogir_hl 48")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    hl.exec_cmd("dunst")
    -- hl.exec_cmd("bluetoothctl connect 6C:56:97:58:A9:FF")
    hl.exec_cmd("sleep 5 && spotify")

    hl.exec_cmd("xrandr --output DP-3 --primary")

  end)
end
