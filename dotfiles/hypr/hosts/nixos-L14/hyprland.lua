local nixos_config_path = assert(os.getenv("NIXOS_CONFIG_PATH"), "NIXOS_CONFIG_PATH is not set")
local hostname = assert(os.getenv("HOSTNAME"), "HOSTNAME is not set")

local host_path = nixos_config_path .. "/dotfiles/hypr/hosts/" .. hostname

package.path = table.concat({
  host_path .. "/?.lua",
  host_path .. "/?/init.lua",
  package.path,
}, ";")

require("main") -- modifying main.lua causes hyprland to reload the config. Otherwise, with home manager, would have to rebuild every time, I think
