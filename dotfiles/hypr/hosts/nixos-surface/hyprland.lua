local nixos_config_path = assert(os.getenv("NIXOS_CONFIG_PATH"), "NIXOS_CONFIG_PATH is not set")
local hostname = assert(os.getenv("HOSTNAME"), "HOSTNAME is not set")

local host_path = nixos_config_path .. "/dotfiles/hypr/hosts/" .. hostname
local shared_path = nixos_config_path .. "/dotfiles/hypr/hosts/main_configs"

package.path = table.concat({
  host_path .. "/?.lua",
  host_path .. "/?/init.lua",
  shared_path .. "/?.lua",
  shared_path .. "/?/init.lua",
  package.path,
}, ";")

require("main")
