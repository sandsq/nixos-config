local nixos_config_path = assert(os.getenv("NIXOS_CONFIG_PATH"), "NIXOS_CONFIG_PATH is not set")
local hostname = assert(os.getenv("HOSTNAME"), "HOSTNAME is not set")

require(nixos_config_path .. "/dotfiles/hypr/hosts/" .. hostname .. "/main")
