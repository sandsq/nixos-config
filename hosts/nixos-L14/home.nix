{
  pkgs,
  inputs,
  lib,
  ...
}:
let
  home_directory = "/home/sand";
in
{
  home.username = "sand";
  home.homeDirectory = home_directory;

  imports = [
    ../../home_manager_modules
  ];
  hyprland_home_manager_module.enable = true;
  hyprland_home_manager_module.conf_path = ../../dotfiles/hypr/hosts/nixos-L14/hyprland.conf;
  hyprland_home_manager_module.include_basics = false;

  home.packages = with pkgs; [
    godot
    godot-mono
    neovim
    nodejs
    claude-code
    google-chrome
    vlc
    discover-overlay
    spotify
  ];
  programs.claude-code.mcpServers = {
    godot = {
      command = "npx";
      args = [
        "-y"
        "godot-mcp-server"
      ];
      type = "stdio";
    };
  };

  home.stateVersion = "26.05";
}
